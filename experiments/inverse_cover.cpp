// Applegate-Lagarias style cover of unit targets by a variable number
// of inverse odd steps. Build with g++ -std=c++17 -O3 inverse_cover.cpp
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>

using U = std::uint64_t;
constexpr int table=12, depth=28;
constexpr int odd=28, even=31;
U p[depth+2];
std::vector<unsigned char> cost[table+1];

// Try each number r of initial doublings before the first odd inverse.
// After consuming one ternary digit only the next b digits matter.
bool fits(U z, int b, int budget) {
    if (b<=table) return cost[b][z]<=budget;
    for (int r=0; r<=budget; ++r) {
        z*=2;
        if (z>=p[b+1]) z-=p[b+1];
        if (z%3==1 && (z/3)%3 && fits(z/3,b-1,budget-r)) return true;
    }
    return false;
}

int main() {
    p[0]=1;
    for(int i=1;i<=depth+1;++i) p[i]=p[i-1]*3;
    cost[0]={255,0,0};
    for(int b=1;b<=table;++b) {
        U m=p[b+1];
        cost[b].assign(m,255);
        for (U x=1; x<m; ++x) if (x%3) {
            U z=x;
            int best=255;
            for(int r=0;r<best;++r) {
                z*=2;
                if(z>=m) z-=m;
                if(z%3==1 && r+cost[b-1][z/3]<best) best=r+cost[b-1][z/3];
            }
            assert(best<=3*b);
            cost[b][x]=best;
        }
    }
    std::vector<U> active{1,2};
    U covered=0, leaves=0;
    for(int b=1;b<=depth;++b) {
        std::vector<U> next;
        U hits=0;
        for (U a:active) for(int i=0;i<3;++i) {
            U x=a+i*p[b];
            if(fits(x,b,even*b/odd)) ++hits;
            else next.push_back(x);
        }
        covered+=hits*p[depth-b];
        leaves+=hits;
        active.swap(next);
        std::cout<<b<<" odds, at most "<<even*b/odd<<" doublings: "
                 <<hits<<" accepted, "<<active.size()<<" unresolved"<<std::endl;
    }
    std::cout<<"leaves "<<leaves<<", covered "<<covered<<" of "<<2*p[depth]<<std::endl;
    return active.empty() && covered==2*p[depth] ? 0:1;
}
