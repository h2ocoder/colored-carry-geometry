// g++ -O3 -std=c++17 -fopenmp exponent_range.cpp -lgmpxx -lgmp -o exponent_range
// ./exponent_range 3 32    checks all 1 <= m <= 2^32 from the base 3.
// Exact modular pruning. No claim that all these starts reach 1.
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
using u64=uint64_t;
using u128=unsigned __int128;
constexpr int limit=1024;
int K, d;
unsigned long p;
int minimum_ones[limit+1];
u128 squares[64], three[130];
void require(bool ok) {if(!ok) throw runtime_error("certificate failed");}

struct Statistics {
    array<u64,limit+1> histogram{}, witness{};
    void count(int j,u64 copies,u64 m) {
        if(!histogram[j] || m<witness[j]) witness[j]=m;
        histogram[j]+=copies;
    }
    void add(const Statistics& s) {
        for(int j=1;j<=limit;j++) if(s.histogram[j]) count(j,s.histogram[j],s.witness[j]);
    }
};

// With large=true use just the parity decisions, using a fixed 1024-bit
// representative. With large=false compare actual iterates with the start.
int replay(u64 m,bool large) {
    mpz_class start,p0=p,mod=mpz_class(1)<<limit;
    if(large) mpz_powm_ui(start.get_mpz_t(),p0.get_mpz_t(),m,mod.get_mpz_t());
    else mpz_ui_pow_ui(start.get_mpz_t(),p,m);
    mpz_class z=start;
    int s=0;
    for(int j=1;j<=limit;j++) {
        if(mpz_odd_p(z.get_mpz_t())) {z=z*3+1; s++;}
        z>>=1;
        if(large ? s<minimum_ones[j] : z<start) return j;
    }
    throw runtime_error("unresolved exponent "+to_string(m));
}

struct Node {
    u64 m;       // low r bits of the exponent
    int r, s;    // s odd decisions among the first j=r+d steps
    u128 n, x;   // start mod 2^128, current state mod 2^(128-j)
};
vector<Node> tasks;

// Each child agrees on the first r+d decisions by successive squaring.
// T^j(n')-T^j(n) = 3^s (n'-n)/2^j, evaluated in unsigned arithmetic.
void visit(Node node,Statistics& stats,int cut) {
    const int i=node.r+d;
    if(node.r==cut) {tasks.push_back(node);return;}
    if(node.r==K) {
        u128 x=node.x;
        int s=node.s;
        for(int j=i+1;j<=128;j++) {
            if(x&1) {x=x*3+1; ++s;}
            x>>=1;
            if(s<minimum_ones[j]) {stats.count(j,1,node.m);return;}
        }
        int j=replay(node.m,true);
        require(j>128);
        stats.count(j,1,node.m);return;
    }
    const u128 n2=node.n*squares[node.r];
    const u128 shift=((n2-node.n)>>i)*three[node.s];
    require(shift&1);
    for(int bit=0;bit<=1;++bit) {
        const u64 m=node.m+(u64(bit)<<node.r);
        u128 x=node.x+(bit?shift:0);
        int s=node.s;
        if(x&1) {x=x*3+1; ++s;}
        x>>=1;
        if(s<minimum_ones[i+1]) stats.count(i+1,u64(1)<<(K-node.r-1),m);
        else visit({m,node.r+1,s,bit?n2:node.n,x},stats,cut);
    }
}

int main(int argc,char** argv) {
    require(argc==3);
    p=stoul(argv[1]); K=stoi(argv[2]);
    require(sizeof(unsigned long)>=8 && p%4==3 && p<(1UL<<32) && K>=10 && K<=55);
    d=__builtin_ctzl(p+1);
    mpz_class power=1;
    int b=0;
    for(int j=1;j<=limit;j++) {
        while(mpz_sizeinbase(power.get_mpz_t(),2)<=size_t(j)) {power*=3; ++b;}
        minimum_ones[j]=b;
    }
    squares[0]=p;
    for(int j=1;j<64;j++) squares[j]=squares[j-1]*squares[j-1];
    three[0]=1;
    for(int j=1;j<130;j++) three[j]=3*three[j-1];
    for(u64 m=1;m<=limit;m++) require(replay(m,true)==replay(m,false));
    // Even exponents always drop on step 2. Odd exponents start with 1^d0.
    Statistics total;
    total.count(2,u64(1)<<(K-1),2);
    u128 x=p;
    for(int i=0;i<d;i++){require(x&1);x=(3*x+1)>>1;}
    require(!(x&1));
    visit({1,1,d,p,x>>1},total,min(K,17));
    vector<Statistics> pieces(omp_get_max_threads());
    #pragma omp parallel for schedule(dynamic,4)
    for(size_t i=0;i<tasks.size();i++) visit(tasks[i],pieces[omp_get_thread_num()],-1);
    for(const auto& part:pieces) total.add(part);

    // Independent ballot count for every stage with complete parity coverage.
    array<u64,130> active{},next{};
    active[d]=1;
    for(int j=d+2;j<=K+d;j++) {
        next.fill(0);u64 crossing=0;
        for(int s=0;s<=j;s++) for(int a=0;a<2;a++) {
            if(s+a<minimum_ones[j]) crossing+=active[s];
            else next[s+a]+=active[s];
        }
        require(total.histogram[j]==(crossing<<(K+d-j)));
        active=next;
    }
    u64 sum=0;
    int last=0;
    for(int j=1;j<=limit;j++) if(total.histogram[j]) {
        sum+=total.histogram[j]; last=j;
        require(replay(total.witness[j],true)==j);
    }
    require(sum==(u64(1)<<K));
    cout<<"base "<<p<<"  exponents 1.."<<sum<<"  maximum "<<last
        <<"  least_maximizer "<<total.witness[last]<<"\n";
    cout<<"first_drop count least_exponent\n";
    for(int j=1;j<=last;j++) if(total.histogram[j])
        cout<<j<<" "<<total.histogram[j]<<" "<<total.witness[j]<<"\n";
}
