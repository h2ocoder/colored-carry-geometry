// Exact finite certificates for T applied to 3^a 5^b, a,b>0.
// g++ -O3 -std=c++17 -fopenmp experiments/sparse_products.cpp -lgmpxx -lgmp -o /tmp/sparse-products
// OMP_NUM_THREADS=7 /tmp/sparse-products 7
// W bounds the combined number of signed binary terms in a,b. The
// nonadjacent normalization is proved in sparse_power_descent.py.
// N limits the available parity prefix, never the size of a or b.
// The block table and low-limb state follow sparse_primes.cpp.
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


constexpr int prime[2]={3,5};
const mpz_class binary_modulus=mpz_class(1)<<N;
mpz_class power[2][2][N];
u128 diff[2][2][N];
void powers(){
    mpz_class M=binary_modulus<<128;
    for(int c=0;c<2;c++) for(int neg=0;neg<2;neg++){
        mpz_class z=prime[c];
        if(neg) require(mpz_invert(z.get_mpz_t(),z.get_mpz_t(),M.get_mpz_t()));
        for(int b=0;b<N;b++){
            power[c][neg][b]=z%binary_modulus;
            if((c==1 || b>=1) && b+2<=N){
                // Adding a signed digit at position b changes the
                // start by an odd multiple of 2^(b+2). For the 3-side
                // the bit at position zero is always at the root.
                mpz_class delta=z-1;
                require(mpz_scan1(delta.get_mpz_t(),0)==unsigned(b+2));
                delta >>= b+2;
                diff[c][neg][b]=low(delta);
            }
            z=z*z%M;
        }
    }
}

struct Digit { int c, neg, bit; };
struct Word {
    array<Digit,W> d{};
    int len=0;
    void push(int c, int neg, int b){
        require(len<W);
        d[len++]={c,neg,b};
    }
    mpz_class residue() const {
        mpz_class z=1;
        for(int j=0;j<len;j++){
            auto [c,neg,b]=d[j];
            z=z*power[c][neg][b]%binary_modulus;
        }
        return z;
    }
    array<mpz_class,2> values() const {
        array<mpz_class,2> a{0,0};
        int last[2]={-2,-2};
        for(int j=0;j<len;j++){
            auto [c,neg,b]=d[j];
            require(last[c]+2<=b);
            last[c]=b;
            mpz_class bit=mpz_class(1)<<b;
            if(neg) a[c]-=bit; else a[c]+=bit;
        }
        return a;
    }
};
bool earlier(const Word &x,const Word &y){
    if(x.len!=y.len) return x.len<y.len;
    for(int k=0;k<x.len;k++){
        auto a=x.d[k],b=y.d[k];
        if(a.bit!=b.bit) return a.bit<b.bit;
        if(a.c!=b.c) return a.c<b.c;
        if(a.neg!=b.neg) return a.neg<b.neg;
    }
    return false;
}

void actual(unsigned a,unsigned b,int t){
    mpz_class x,y;
    mpz_ui_pow_ui(x.get_mpz_t(),3,a);
    mpz_ui_pow_ui(y.get_mpz_t(),5,b);
    mpz_class n=x*y,z=n;
    for(int j=1;j<=t;j++){
        if(mpz_odd_p(z.get_mpz_t())) z=z*3+1;
        z>>=1;
        require((z<n)==(j==t));
    }
}
struct Record {
    int maximum=0;
    Word winner;
    void add(int t,const Word &w){
        if(t>maximum || (t==maximum && earlier(w,winner))){
            maximum=t; winner=w;
        }
    }
    void show(int a,int b) const {
        require(maximum>0);
        auto v=winner.values();
        require(v[0]>0 && v[1]>0);
        cout<<"weights "<<a<<" "<<b<<" maximum "<<maximum;
        mpz_class z=1;
        for(int c=0;c<2;c++){
            cout<<(c==0?" a":" b");
            int count=0;
            for(int k=0;k<winner.len;k++){
                auto d=winner.d[k];
                if(d.c==c){
                    count++;
                    cout<<(d.neg?" -2^":" +2^")<<d.bit;
                }
            }
            require(count<=(c==0?a:b));
            mpz_class u=prime[c],p;
            mpz_powm(p.get_mpz_t(),u.get_mpz_t(),v[c].get_mpz_t(),binary_modulus.get_mpz_t());
            z=z*p%binary_modulus;
        }
        // Independent replay, using the completed positive exponents.
        mpz_class f=1;
        for(int i=1;i<=maximum;i++){
            if(mpz_odd_p(z.get_mpz_t())){z=3*z+1; f*=3;}
            z>>=1;
            require((f<(mpz_class(1)<<i))==(i==maximum));
        }
        if(v[0]+v[1]<maximum) actual(v[0].get_ui(),v[1].get_ui(),maximum);
        cout<<"\n";
    }
};
struct Stats {
    array<u64,W+1> nodes{};
    u64 small=0, full=0, ties=0;
    Record rec[W+1][W+1];
    void merge(const Stats &o) {
        for(int a=1;a<=W;a++){
            nodes[a]+=o.nodes[a];
            for(int b=1;b<=W;b++) rec[a][b].add(o.rec[a][b].maximum,o.rec[a][b].winner);
        }
        small+=o.small;full+=o.full;ties+=o.ties;
    }
};
// last is signed (position+1), or zero for an empty coordinate.
struct Tags { int last[2]={0,0}, weight[2]={0,0}; };
struct Job { Word w; Tags tags; State st; int known; };
vector<Job> jobs;
int limit;

struct Search {
    Stats stats;
    Word w;
    // Replay all N low bits from the signed powers if needed.
    int refill(){
        stats.full++;
        mpz_class z=w.residue();
        int k=0;
        for(int j=0;j<N;j+=B){
            int r=z.get_ui()&MASK,g=k-need[j];
            if(g<B && cuts[j][g][r]) return j+cuts[j][g][r];
            z>>=B;
            z=z*scale[r]+tail[r];k+=ones[r];
        }
        throw runtime_error("no slope crossing found within precision");
    }
    void refresh(State &st){
        mpz_class z=w.residue();
        u128 f=low(z);
        int k=0,j=0;
        for(;j+B<=st.i;j+=B){
            int r=z.get_ui()&MASK;
            z>>=B;
            z=z*scale[r]+tail[r];f*=scale[r];k+=ones[r];
        }
        for(;j<st.i;j++){
            if(mpz_odd_p(z.get_mpz_t())){ z=z*3+1; f*=3; k++; }
            z>>=1;
        }
        require(st.s==k);
        st={low(z),f,st.i,k,min(128,N-st.i)};
    }
    void visit(Tags tags,State st,int known,bool split){
        int k=w.len;
        if(split && k==3){ jobs.push_back({w,tags,st,known});return; }
        int t=known?known:st.crossing();
        if(!t) t=refill();
        ++stats.nodes[k];
        auto [side,sign,top]=w.d[k-1];
        if(k>1 && top==w.d[k-2].bit) ++stats.ties;
        int a=tags.weight[0]+(tags.last[0]<=0);
        int b=tags.weight[1]+(tags.last[1]<=0);
        require(a+b<=limit);
        // At a positive prefix the largest occupied bit h gives one
        // exponent >=2^(h-1) by nonadjacency. For h>=12 this exceeds
        // N. Whenever a+b (as values) >= t, the slope crossing gives
        // an actual drop since the affine constant < 3^t <= 3^a5^b.
        if(a+b==k && top<=11){
            auto v=w.values();
            require(v[0]>0 && v[1]>0);
            if(v[0]+v[1]<t){ ++stats.small;actual(v[0].get_ui(),v[1].get_ui(),t); }
        }
        // Any next digit at bit h above the cutoff preserves all t
        // decisions, since each further factor is 1 mod 2^(h+2).
        // It also makes one final positive exponent >= 2^(h-1) >= t.
        // This argument allows tied bit positions and cancellation.
        const int cutoff=max(t-3,32-__builtin_clz(unsigned(t-1)));
        Record &r=stats.rec[a][b];
        if(t>=r.maximum){
            Word complete=w;
            // Every nonpositive coordinate can be made positive with
            // one remote digit, preserving the prefix and its crossing.
            for(int c=0;c<2;c++) if(tags.last[c]<=0)
                complete.push(c,0,max(top+2,cutoff+1));
            r.add(t,complete);
        }
        if(k==limit) return;
        // Sort both nonadjacent expansions together by (bit,side).
        // Equal positions on opposite sides are processed 3 then 5.
        for(int h=top;h<=cutoff;h++){
            int i=h+2;
            if(i<t){
                while(st.i<i){ if(!st.h) refresh(st);st.advance(); }
                require(st.i==i);
                if(st.h<64 && i+st.h<N) refresh(st);
            }
            for(int c=0;c<2;c++){
                if(h==top && c<=side) continue;
                if(tags.last[c] && h<abs(tags.last[c])+1) continue;
                for(int neg=0;neg<=1;neg++){
                    Tags next=tags;
                    next.last[c]=(neg?-1:1)*(h+1);
                    next.weight[c]++;
                    if(k+1+(next.last[0]<=0)+(next.last[1]<=0)>limit) continue;
                    w.push(c,neg,h);
                    if(i>=t) visit(next,st,t,split);
                    else{
                        u128 delta=st.f*diff[c][neg][h];
                        State child=st;
                        child.x+=delta;
                        if(i<128) child.f+=delta<<i;
                        visit(next,child,0,split);
                    }
                    --w.len;
                }
            }
        }
    }
};
int main(int argc,char** argv){
    limit=argc>1?stoi(argv[1]):7;
    require(limit>=2 && limit<=W);
    init();powers();
    Search root;
    // If a is even, 3^a 5^b == 1 mod 4, giving a drop at 2.
    // Thus a's lowest occupied bit is zero, with either sign.
    for(int neg=0;neg<=1;neg++){
        if(2+neg>limit) continue;
        u128 x=low(power[0][neg][0]);
        root.w.push(0,neg,0);
        root.visit({{neg?-1:1,0},{1,0}},{x,x,0,0,128},0,true);
        --root.w.len;
    }
    #pragma omp parallel
    {
        Search s;
        #pragma omp for schedule(dynamic,1)
        for(size_t j=0;j<jobs.size();j++){
            Job job=jobs[j];
            s.w=job.w;
            s.visit(job.tags,job.st,job.known,false);
        }
        #pragma omp critical
        root.stats.merge(s.stats);
    }
    auto &all=root.stats;
    cout<<"bases 3 5 total_signed_weight "<<limit<<" precision "<<N<<"\nnodes_by_level";
    u64 n=0;
    for(int j=1;j<=limit;j++){ cout<<" "<<all.nodes[j];n+=all.nodes[j]; }
    cout<<"\nnodes "<<n<<" small_checks "<<all.small<<" full_replays "<<all.full
        <<" tied_digits "<<all.ties<<"\n";
    // A certificate with coordinate budgets (i,j) also works as a
    // witness under any larger pair of budgets.
    int best=0;
    for(int sum=2;sum<=limit;sum++) for(int a=1;a<sum;a++){
        int b=sum-a;
        Record &r=all.rec[a][b];
        for(auto &p:{all.rec[a-1][b],all.rec[a][b-1]}) r.add(p.maximum,p.winner);
        r.show(a,b);
        best=max(best,r.maximum);
    }
    cout<<"sharp_maximum "<<best<<"\n";
}
