// Independent exhaustive census for unsigned changes modulo eight.
// g++ -O3 -std=c++17 record_check.cpp -o record_check && ./record_check
#include <algorithm>
#include <iomanip>
#include <string>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#ifdef NDEBUG
#error Enable assertions
#endif

std::uint64_t record(std::uint64_t x) {
    std::uint64_t z=0;
    for(int i=0;i<20;++i) {
        const auto y=(x%2) ? (3*x+1)/2 : x/2;
        const auto d=y>x ? y-x : x-y;
        z=8*z+(d%8);
        x=y;
    }
    return z;
}

int main() {
    constexpr unsigned N=1u<<23;
    std::vector<std::uint64_t> all;
    all.reserve(N);
    std::uint64_t needle=0;
    for(char s: std::string("46365365327211572534")) needle=8*needle+(s-'0');

    for(unsigned x=1;x<=N;++x) {
        auto z=record(x);
        if(z==needle) assert(x==3141592);
        all.push_back(z);
    }
    std::sort(all.begin(),all.end());
    assert(std::count(all.begin(),all.end(),needle)==1);
    unsigned unique=0, paired=0;
    for(unsigned i=0;i<N;){
        unsigned j=i+1;
        while(j<N && all[j]==all[i]) ++j;
        assert(j-i<=2);
        if(j-i==1) ++unique; else ++paired;
        i=j;
    }
    assert(unique==N-16 && paired==8);
    std::cout<<unique<<" singletons and "<<paired<<" pairs"<<std::endl;

    // Recompute only the sixteen boundary records and verify all predicted pairs.
    for(unsigned c: {0u,1u}) for(unsigned j=0;j<4;++j){
        auto rep=[](unsigned t){return ((t-1)%(1u<<23))+1;};
        unsigned x=rep(2*c+j*(N/4)), y=rep(2*c+N-1-j*(N/4));
        assert(record(x)==record(y));
        std::cout<<x<<" "<<y<<" "<<std::oct<<std::setfill('0')<<std::setw(20)<<record(x)<<std::dec<<"\n";
    }
}
