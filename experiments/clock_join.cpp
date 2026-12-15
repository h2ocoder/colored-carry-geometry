// Exact fixed-(n,s) carry census on every divisor of D=2^n-3^s.
// g++ -O3 -std=c++17 clock_join.cpp -o clock_join && ./clock_join
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <vector>
using Z=std::uint64_t;
using Wide=__uint128_t;
using Lists=std::vector<std::vector<Z>>;
Z power3(int k){Z a=1;while(k-->0)a*=3;return a;}
void halves(Lists& l,int h,int i=0,int k=0,Z c=0){
    if(i==h){l[k].push_back(c);return;}
    halves(l,h,i+1,k,c);
    halves(l,h,i+1,k+1,3*c+(Z(1)<<i));
}
Z join(const Lists& v,int h,int s,Z m){
    Z res=0;
    std::vector<Z> a,b;
    for(int k=std::max(0,s-h);k<=std::min(h,s);k++){
        Z factor=power3(s-k);
        a.clear();b.clear();
        for(Z x:v[k])a.push_back(Wide(x)*factor%m);
        for(Z y:v[s-k])b.push_back((m-Z((Wide(y)<<h)%m))%m);
        std::sort(a.begin(),a.end());std::sort(b.begin(),b.end());
        for(size_t i=0,j=0;i<a.size()&&j<b.size();){
            if(a[i]<b[j])i++;
            else if(b[j]<a[i])j++;
            else{
                Z x=a[i];size_t u=i,vv=j;
                while(i<a.size()&&a[i]==x)i++;
                while(j<b.size()&&b[j]==x)j++;
                res+=Z(i-u)*(j-vv);
            }
        }
    }
    return res;
}
Z choose(int n,int k){
    Wide r=1;
    for(int j=1;j<=k;j++)r=r*(n+1-j)/j;
    return Z(r);
}
Z direct(int n,int s,Z m){
    Z ans=0;
    for(Z mask=0;mask<(Z(1)<<n);mask++){
        if(__builtin_popcountll(mask)!=s)continue;
        Z c=0;
        for(int i=0;i<n;i++)if((mask>>i)&1)c=3*c+(Z(1)<<i);
        ans+=(c%m==0);
    }
    return ans;
}
void run(int n,int s,bool check){
    if(n<2||n>46||n%2||s<1||s>29||power3(s)>=(Z(1)<<n))
        throw std::invalid_argument("require even n=2..46, 1<=s<=29, D positive");
    int h=n/2;
    Z d=(Z(1)<<n)-power3(s);
    Lists v(h+1);halves(v,h);
    std::vector<Z> divs;
    for(Z a=1;a<=d/a;a++)if(d%a==0){
        divs.push_back(a);
        if(d/a!=a)divs.push_back(d/a);
    }
    std::sort(divs.rbegin(),divs.rend());
    std::map<Z,Z> exact;
    if(!check)std::cout<<"n="<<n<<" s="<<s<<" D="<<d<<" words="<<choose(n,s)<<"\nmodulus,closures,exact_gcd,reduced_denominator\n";
    for(Z m:divs){
        Z z=join(v,h,s,m);
        if(check)assert(z==direct(n,s,m));
        if(m==1)assert(z==choose(n,s));
        Z e=z;
        for(auto [u,f]:exact)if(u%m==0){assert(e>=f);e-=f;}
        exact[m]=e;
        if(!check)std::cout<<m<<','<<z<<','<<e<<','<<d/m<<std::endl;
    }
    Z tot=0;for(auto [u,f]:exact)tot+=f;
    assert(tot==choose(n,s));
}
int main(int argc,char** argv){
#ifdef NDEBUG
#error Compile with assertions enabled
#endif
    for(int n=2;n<=14;n+=2)for(int s=1;power3(s)<(Z(1)<<n);s++)run(n,s,true);
    if(argc==3){run(std::stoi(argv[1]),std::stoi(argv[2]),false);return 0;}
    run(38,16,false);run(46,29,false);
}
