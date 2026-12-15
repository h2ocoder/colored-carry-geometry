// Reproduce the signed-weight survey from the repository root.
// g++ -O3 -std=c++17 -fopenmp experiments/sparse_primes.cpp -lgmpxx -lgmp -o /tmp/sparse-primes
// OMP_NUM_THREADS=7 /tmp/sparse-primes 10000 6
// Set a third argument to 1 to also print individual certificates.
// See sparse_power_descent.py for the pruning argument and Python reference.
// Every positive exponent with a signed representation of weight <= limit
// has a nonadjacent signed representation of at most that weight. In ds,
// signed entry +/-k records +/-2^(k-1), starting with a term at bit zero.
// Only odd m with p == 3 mod 4 require a tree. A start divisible by 2
// falls on the first step, and a start == 1 mod 4 falls on the second.
// The threshold N limits how long a parity prefix we may test, never the
// exponent range. The run aborts if it cannot certify a required crossing.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>
#include <gmpxx.h>
#include <omp.h>
using namespace std;
using u64 = uint64_t;
using u128 = unsigned __int128;
constexpr int N = 1280, B = 8, W = 8, MASK = (1 << B) - 1;
using digits = array<int,W>;
void require(bool ok) { if (!ok) throw runtime_error("unresolved or failed check"); }

int need[N+1], scale[MASK+1], tail[MASK+1], ones[MASK+1];
unsigned char stop[B+1][B][MASK+1];
const unsigned char (*cuts[N])[MASK+1];

void init() {
    // need[i] is the least s such that 3^s >= 2^i.
    mpz_class power = 1;
    for (int i=1; i<=N; ++i) {
        need[i]=need[i-1];
        if (mpz_sizeinbase(power.get_mpz_t(),2) <= size_t(i)) {
            power*=3;
            ++need[i];
        }
    }
    // Each B-step block has only B+1 possible threshold profiles.
    // For every starting surplus less than B record the first crossing.
    vector<array<int,B>> patterns;
    for (int j=0; j+B<=N; ++j) {
        array<int,B> profile;
        for (int i=0;i<B;i++) profile[i]=need[j+i+1]-need[j];
        int phase=find(patterns.begin(),patterns.end(),profile)-patterns.begin();
        require(phase<=B);
        cuts[j]=stop[phase];
        if (phase < int(patterns.size())) continue;
        patterns.push_back(profile);
        for (int r=0;r<=MASK;r++) {
            int x=r,s=0,c=1;
            for (int i=0;i<B;i++) {
                if (x&1) {x=3*x+1; s++; c*=3;}
                x>>=1;
                for (int g=0; g<B; g++)
                    if (g+s<profile[i] && !stop[phase][g][r])
                        stop[phase][g][r]=i+1;
            }
            ones[r]=s; scale[r]=c; tail[r]=x;
        }
    }
}

struct Result {
    int base=0, best=0, length=0;
    array<u64,W> count{};
    array<int,W> maxima{};
    u64 small=0, fallbacks=0;
    digits winner{};
    mpz_class exponent;
};

mpz_class value(const digits &ds, int w) {
    mpz_class r=0;
    for (int i=0;i<w;i++) {
        mpz_class bit=mpz_class(1)<<(abs(ds[i])-1);
        if (ds[i]>0) r+=bit; else r-=bit;
    }
    return r;
}

inline u128 low(const mpz_class &z) {
    static_assert(GMP_NUMB_BITS==64);
    return (u128(mpz_getlimbn(z.get_mpz_t(),1))<<64) | mpz_getlimbn(z.get_mpz_t(),0);
}

struct State {
    // x=T^i(p^r), f=3^s p^r, both modulo 2^h. When a step consumes
    // one low bit, overflow of unsigned 128-bit operations is harmless:
    // the next state only promises h-1 bits. The same applies to blocks.
    u128 x,f;
    int i,s,h;
    void advance() {
        if (x&1) { x=3*x+1; f*=3; ++s; }
        x>>=1;
        ++i; --h;
    }
    int crossing() const {
        u128 y=x;
        int j=i,k=s;
        int end=min(N,i+h);
        while (j+B<=end) {
            int r=y&MASK, g=k-need[j];
            if (g<B) {
                int t=cuts[j][g][r];
                if (t) return j+t;
            }
            y=(y>>B)*scale[r]+tail[r];
            k+=ones[r]; j+=B;
        }
        return 0; // Insufficient known bits. Replay with GMP.
    }
};

struct Checker {
    int p,d,limit;
    digits ds{};
    Result result;
    array<vector<mpz_class>,2> pow2;
    u128 diff[2][N+1];
    mpz_class modulus=mpz_class(1)<<N;
    explicit Checker(int prime, int weight): p(prime), d(__builtin_ctz(prime+1)+1), limit(weight) {
        result.base=p;
        // pow2[neg][b] = p^(+/- 2^b) mod 2^N.
        // For b>=2, diff holds (p^(+/- 2^b)-1)/2^(b+d-1) mod 2^128.
        mpz_class M=modulus<<128;
        for (int neg=0;neg<2;neg++) {
            mpz_class z=p;
            if (neg) require(mpz_invert(z.get_mpz_t(),z.get_mpz_t(),M.get_mpz_t())!=0);
            for (int b=0;b<N;b++) {
                pow2[neg].push_back(z%modulus);
                if (b>=2 && b+d-1<=N) {
                    mpz_class delta=(z-1)>>(b+d-1);
                    require(mpz_odd_p(delta.get_mpz_t()));
                    diff[neg][b]=low(delta);
                }
                z=z*z%M;
            }
        }
    }
    // Full replay from the signed low digits. The representative has
    // the right first N parities even for a negative partial exponent.
    int refill(int w, State &) {
        ++result.fallbacks;
        mpz_class start=1;
        for (int j=0;j<w;j++)
            start=(start*pow2[ds[j]<0][abs(ds[j])-1])%modulus;
        mpz_class z=start;
        int k=0;
        u128 f=low(start);
        for (int j=0;j<N;j+=B) {
            int r=z.get_ui()&MASK, g=k-need[j];
            if (g<B && cuts[j][g][r]) return j+cuts[j][g][r];
            z>>=B;
            z=z*scale[r]+tail[r];
            f*=scale[r]; k+=ones[r];
        }
        throw runtime_error("raise precision");
    }
    // Rebuild the exact state at a given time i, carrying up to 128
    // fresh known bits. The caller has already certified survival to i.
    void refresh(int w, State &st) {
        mpz_class z=1;
        for (int j=0;j<w;j++)
            z=(z*pow2[ds[j]<0][abs(ds[j])-1])%modulus;
        u128 f=low(z);
        int i=st.i, k=0,j=0;
        for (;j+B<=i;j+=B) {
            int r=z.get_ui()&MASK;
            z>>=B;
            z=z*scale[r]+tail[r]; f*=scale[r]; k+=ones[r];
        }
        for (;j<i;j++) {
            if (mpz_odd_p(z.get_mpz_t())) {z=z*3+1; f*=3; k++;}
            z>>=1;
        }
        require(st.s==k);
        st={low(z),f,i,k,min(128,N-i)};
    }
    void actual_check(unsigned m, int t) const {
        mpz_class start;
        mpz_ui_pow_ui(start.get_mpz_t(),p,m);
        mpz_class z=start;
        for (int i=0;i<t;i++) {
            if (mpz_odd_p(z.get_mpz_t())) z=z*3+1;
            z>>=1;
        }
        require(z<start);
    }
    void visit(int w, State st, int known=0) {
        const int last=ds[w-1], top=abs(last)-1;
        int t=known ? known : st.crossing();
        if (!t) t=refill(w,st);
        result.count[w-1]++;
        result.maxima[w-1]=max(t,result.maxima[w-1]);
        // A positive partial r with highest bit b satisfies r>=2^(b-1).
        // Thus if b>11, r>=2048>N. When r>=t, the slope crossing forces
        // the actual drop since the affine constant is <3^t<=p^r.
        if (last>0 && top<=11) {
            int r=0;
            for (int j=0;j<w;j++) r+=(ds[j]>0?1:-1)*(1<<(abs(ds[j])-1));
            if (r<t) { ++result.small; actual_check(r,t); }
        }
        // An occupied bit above cutoff preserves the first t decisions
        // by v2(p^(2^b)-1)=d+b-1. The completed exponent is then >=t.
        // A negative partial can realize t by appending one large + digit.
        const int cutoff=max(t-d,32-__builtin_clz(unsigned(t-1)));
        if (t>result.best) {
            result.best=t; result.winner=ds; result.length=w;
            if (last<0) {
                require(w<limit);
                result.winner[w]=max(top+2,cutoff+1)+1;
                result.length=w+1;
            }
        }
        if (w==limit || cutoff<top+2) return;
        // If a child enters at bit b, i=b+d-1 decisions are shared.
        // The difference at time i is f*(p^(+/-2^b)-1)/2^i.
        for (int b=top+2; b<=cutoff; ++b) {
            int i=b+d-1;
            if (i<t) {
                while (st.i<i) {
                    if (!st.h) refresh(w,st);
                    st.advance();
                }
                if (st.h<64 && i+st.h<N) refresh(w,st);
            }
            for (int neg=0; neg<=int(w+1<limit); ++neg) {
                ds[w]=(neg?-1:1)*(b+1);
                if (i>=t) { visit(w+1,st,t); continue; }
                const u128 delta=st.f*diff[neg][b];
                State child=st;
                child.x+=delta;
                if (i<128) child.f+=(delta<<i);
                visit(w+1,child);
            }
        }
    }
    Result run() {
        for (int neg=0;neg<2;neg++) {
            u128 x=low(pow2[neg][0]);
            ds[0]=neg?-1:1;
            visit(1,{x,x,0,0,128});
        }
        // Independent one-division replay of an attaining exponent.
        mpz_class m=value(result.winner,result.length),base=p,z;
        require(m>0 && result.length<=limit);
        for (int i=1;i<result.length;i++)
            require(abs(result.winner[i])>=abs(result.winner[i-1])+2);
        mpz_powm(z.get_mpz_t(),base.get_mpz_t(),m.get_mpz_t(),modulus.get_mpz_t());
        int k=0;
        for (int i=1;i<=result.best;i++) {
            if (mpz_odd_p(z.get_mpz_t())) {z=z*3+1; ++k;}
            z>>=1;
            require((k<need[i])==(i==result.best));
        }
        if (m<result.best) actual_check(m.get_ui(),result.best);
        result.exponent=m;
        return result;
    }
};

bool prime(int p) {
    for (int i=2;i*i<=p;i++) if (p%i==0) return false;
    return p>=2;
}
void show(const Result &r,int limit) {
    cout<<"base "<<r.base<<" maximum "<<r.best<<" exponent "<<r.exponent<<" signed_terms";
    for (int j=0;j<r.length;j++) cout<<(r.winner[j]>0?" +2^":" -2^")<<abs(r.winner[j])-1;
    cout<<" nodes";
    for (int j=0;j<limit;j++) cout<<" "<<r.count[j];
    cout<<" maxima";
    for (int j=0;j<limit;j++) cout<<" "<<r.maxima[j];
    cout<<" small "<<r.small<<"\n";
}
int main(int argc,char **argv) {
    init();
    int bound=argc>1?stoi(argv[1]):10000;
    int limit=argc>2?stoi(argv[2]):6;
    bool verbose=argc>3 && stoi(argv[3]);
    require(bound>=4 && bound<=10000000 && limit>=2 && limit<=W);
    vector<int> ps;
    int total=0;
    for (int p=2;p<bound;p++) if (prime(p)) {
        total++;
        if (p%4==3) ps.push_back(p);
    }
    vector<Result> part(ps.size());
    #pragma omp parallel for schedule(dynamic,1)
    for (size_t j=0;j<ps.size();j++) part[j]=Checker(ps[j],limit).run();
    Result all;
    u64 visited=0;
    for (auto &r:part) {
        all.best=max(all.best,r.best);
        for (int j=0;j<limit;j++) {
            visited+=r.count[j];
            all.count[j]+=r.count[j];
            all.maxima[j]=max(all.maxima[j],r.maxima[j]);
        }
        all.small+=r.small; all.fallbacks+=r.fallbacks;
        if (verbose) show(r,limit);
    }
    cout<<"bound_exclusive "<<bound<<" prime_bases "<<total<<" bases_3_mod_4 "<<part.size()
        <<" signed_weight "<<limit<<" precision "<<N<<"\nnodes_by_weight";
    for (int j=0;j<limit;j++) cout<<" "<<all.count[j];
    cout<<"\nmaxima_by_weight";
    for (int j=0;j<limit;j++) cout<<" "<<all.maxima[j];
    cout<<"\ntotal_nodes "<<visited<<" small_checks "<<all.small<<" full_replays "<<all.fallbacks
        <<"\nsharp_maximum "<<all.best<<"\n";
    for (auto &r:part) if (r.best==all.best) show(r,limit);
}
