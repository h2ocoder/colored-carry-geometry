// g++ -std=c++17 -O3 -Wall -Wextra experiments/endpoint_excursions.cpp -o /tmp/excursions
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <algorithm>

using U = __uint128_t;
using Count = std::uint64_t;
constexpr U low = U(28)*1000000000000000000ULL;
constexpr U high = U(605)<<60;
constexpr int horizon = 256;
U powers[61];
bool allowed[2][72][61];
std::string decimal(U x) {
    return x<10 ? std::to_string(unsigned(x)) : decimal(x/10)+char('0'+x%10);
}
struct Scan {
    bool back;
    Count leaves=0, lifts=0, nodes=0;
    int longest=0;
    U witness=0, state=0;
    void extend(U a,U z,int t) {
        if(z<a || z*100000>500001*a) return;
        ++nodes;
        if(t>longest) {longest=t; witness=a; state=z;}
        if(t==horizon) return;
        if(!back) {
            extend(a,(z&1)?(3*z+1)/2:z/2,t+1);
        } else {
            // All interior states must be units modulo 3.
            extend(a,2*z,t+1);
            if(z%3==2) {
                U prev=(2*z-1)/3;
                if(prev%3) extend(a,prev,t+1);
            }
        }
    }

    // On the class a+q*m the state is z+q*stride.
    void visit(int t,int b,U a,U z) {
        U dyad=U(1)<<t, tri=powers[b];
        U m=back?tri:dyad, stride=back?dyad:tri;
        if(t==(back?69:67)) {
            ++leaves;
            U q=a>=low?0:(low-a+m-1)/m;
            for(U x=a+q*m;x<high;x+=m,++q) {
                U end=z+q*stride;
                if(back && (x%3==0 || end%3==0)) continue;
                ++lifts;
                extend(x,end,t);
            }
            return;
        }
        if(!back) {
            int bit=z&1;
            if(allowed[0][t+1][b+bit])
                visit(t+1,b+bit,a,bit?(3*z+1)/2:z/2);
            if(allowed[0][t+1][b+1-bit])
                visit(t+1,b+1-bit,a+m,bit?(z+stride)/2:(3*(z+stride)+1)/2);
        } else {
            if(allowed[1][t+1][b]) visit(t+1,b,a,2*z);
            if(allowed[1][t+1][b+1]) {
                // Choose the unique lift with z+q*2^t = 2 mod 3.
                U q=((2+3-z%3)*(t%2?2:1))%3;
                U y=z+q*stride;
                visit(t+1,b+1,a+q*m,(2*y-1)/3);
            }
        }
    }

    void run() {
        visit(0,0,0,0);
        std::cout<<(back?"backward":"forward")<<" leaves "<<leaves
                 <<" lifts "<<lifts<<" extension nodes "<<nodes
                 <<" longest "<<longest<<" anchor "<<decimal(witness)
                 <<" last "<<decimal(state)<<std::endl;
        assert(longest<horizon);
    }
};
int main(){
    powers[0]=1;
    for(int i=1;i<=60;++i) powers[i]=3*powers[i-1];
    for(int t=1;t<=69;++t) for(int b=0;b<=60;++b) {
        U two=U(1)<<t, three=powers[b];
        allowed[0][t][b]=two<three && three<=5*two;
        allowed[1][t][b]=three<two && 100000*two<=500001*three;
    }
    Scan{false}.run();
    Scan{true}.run();
}
