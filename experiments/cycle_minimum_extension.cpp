// Fixed-point products for cycle_minimum_extension.py. Only the phase
// multiplication wraps, giving exactly the desired reduction mod 2^64.
#include <cstdint>
#include <iostream>
using namespace std;
int main(){
    constexpr int bits=11;
    constexpr uint64_t scale=1ULL<<46;
    uint32_t bounds[4][1<<bits];
    for(int k=1;k<=3;k++) for(auto &v:bounds[k]) {
        if(!(cin>>v) || v>65536) return 1;
    }
    int n;
    uint64_t H;
    while(cin>>n>>H){
        if(n<=0 || n>128 || H==0 || H>=(1ULL<<30)) return 1;
        int k[128];
        uint64_t q[128];
        for(int i=0;i<n;i++){
            if(!(cin>>k[i]>>q[i]) || k[i]<1 || k[i]>3) return 1;
        }
        uint64_t total=0;
        for(uint64_t h=1;h<H;h++){
            uint64_t val=scale;
            for(int i=0;i<n;i++){
                uint64_t j=(q[i]*h)>>(64-bits);
                val=(val*bounds[k[i]][j]+65535)>>16;
                if(val<=1024) break;
            }
            total+=val;
            if(total>scale) break;
        }
        cout<<total<<'\n';
    }
}
