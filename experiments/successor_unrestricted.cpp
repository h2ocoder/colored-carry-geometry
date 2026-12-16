// Unrestricted D candidates through n + 1 <= 2,000,000,000.
// g++ -std=c++17 -O3 experiments/successor_unrestricted.cpp -o /tmp/check_D && /tmp/check_D
// The stored list of all prime values needs about 400 MB.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>

using namespace std;
using i64 = int64_t;
constexpr i64 top = 2000000000, span = 1 << 18;
constexpr i64 X = 31, Y = 37, mod = 1000000007;
vector<int> primes{0,2};  // one-based indexing

void sieve() {
    primes.reserve(100000000);
    vector<i64> small;
    for (i64 n=3; n*n<=top; n+=2) {
        bool prime=true;
        for (i64 p: small) {
            if (p*p>n) break;
            if (n%p==0) { prime=false; break; }
        }
        if (prime) small.push_back(n);
    }
    vector<char> marks(span);
    for (i64 lo=3; lo<=top; lo+=2*span) {
        i64 hi=min(top+1,lo+2*span);
        fill(marks.begin(),marks.end(),0);
        for (i64 p: small) {
            if (p*p>=hi) break;
            i64 first=max(p*p,p*((lo+p-1)/p));
            if (first%2==0) first+=p;
            for (i64 j=first; j<hi; j+=2*p) marks[(j-lo)/2]=1;
        }
        for (i64 j=lo; j<hi; j+=2)
            if (!marks[(j-lo)/2]) primes.push_back(j);
    }
}

// Compute the exact image of M(n) at (X,Y) modulo mod.
// Reducing between multiplications bounds all products below 2^63.
i64 eval(i64 n) {
    if (n==1) return 1;
    if (n==2) return X;
    for (i64 j=1; i64(primes[j])*primes[j]<=n; ++j) {
        if (n%primes[j]) continue;
        return eval(n/primes[j])*(j==1 ? X : eval(j)+Y)%mod;
    }
    auto it=lower_bound(primes.begin(),primes.end(),n);
    if (it==primes.end() || *it!=n) throw runtime_error("missing prime");
    return (eval(it-primes.begin())+Y)%mod;
}

int main() {
    sieve();
    const i64 count=primes.size()-1;
    if (count!=98222287) throw runtime_error("incomplete sieve");
    vector<array<i64,6>> hits;
    i64 pairs=0, safe=0;
    for (i64 u=1; i64(primes[2*u])*primes[2*u]<=count; ++u) {
        const i64 a=eval(u);
        for (i64 v=u; i64(primes[2*u])*primes[2*v]<=count; ++v) {
            const i64 k=i64(primes[2*u])*primes[2*v];
            const i64 q=primes[k], p=(q-1)/2;
            ++pairs;
            // k>=9, so q=2p+1 with p prime implies q=11 mod 12.
            if (q%12!=11) continue;
            auto it=lower_bound(primes.begin(),primes.begin()+k,p);
            if (*it!=p) continue;
            const i64 r=it-primes.begin(), b=eval(v);
            ++safe;
            // Failure excludes polynomial equality. Exact verification
            // for the survivors follows separately from the u=1 formula.
            if ((eval(r)-(X*a%mod)*b-Y*(a+b))%mod==0) {
                hits.push_back({u,v,r,k,p,q});
                cout<<u<<" "<<v<<" "<<r<<" "<<k<<" "<<p<<" "<<q<<"\n";
            }
        }
    }
    cout<<"pairs "<<pairs<<", safe "<<safe<<", modular "<<hits.size()<<"\n";
    const vector<array<i64,6>> expected={
        {1,1,5,9,11,23},{1,3,23,39,83,167},{1,56,997,1839,7883,15767}};
    if (pairs!=3889244 || safe!=131393 || hits!=expected)
        throw runtime_error("unexpected result");
}
