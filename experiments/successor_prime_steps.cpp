// g++ -std=c++17 -O3 experiments/successor_prime_steps.cpp -o /tmp/prime_steps
// Exact finite part of the classification in Successor-steps.md.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;

static constexpr int last = 349999;
static constexpr int span = 1 << 19;
static constexpr int top = 1000000000;

int main() {
    vector<int> small;
    for (int p=3; p*p<=top; p+=2) {
        bool ok=true;
        for (int d: small) {
            if (d*d>p) break;
            if (p%d==0) {ok=false; break;}
        }
        if (ok) small.push_back(p);
    }
    // Only save the first 3*last primes and the two selected prime lists.
    // Both lists have strictly increasing target indices, already known
    // when they are needed because P(m)>m.
    vector<int> primes{0,2}, left(last+1), right(last+1);
    int i=1, j=1, rank=1;
    vector<uint8_t> composite(span);
    for (int lo=3; lo<top && (i<=last || j<=last); lo+=2*span) {
        fill(composite.begin(),composite.end(),0);
        int hi=min(top,lo+2*span);
        for (int p: small) {
            if (p*p>=hi) break;
            int f=max(p*p, ((lo+p-1)/p)*p);
            if (!(f&1)) f+=p;
            for (int a=f; a<hi; a+=2*p) composite[(a-lo)/2]=1;
        }
        for (int a=lo; a<hi; a+=2) {
            if (composite[(a-lo)/2]) continue;
            ++rank;
            if (rank<=3*last) primes.push_back(a);
            if (i<=last && 3*i<=rank && rank==primes[3*i]) {
                left[i]=2*a;
                ++i;
            }
            if (j<=last && 2*j<=rank && rank==3*primes[2*j]) {
                right[j]=a;
                ++j;
            }
        }
    }
    if (i!=last+1 || j!=last+1) throw runtime_error("incomplete sieve");
    vector<int> found;
    int last_negative=0;
    for (int m=1; m<=last; ++m) {
        if (right[m]<left[m]) last_negative=m;
        if (right[m]==left[m]+1) {
            cout<<m<<" "<<left[m]<<" "<<right[m]<<"\n";
            found.push_back(m);
        }
    }
    cout<<"checked "<<last<<", last negative "<<last_negative
        <<", final endpoints "<<left.back()<<" "<<right.back()<<"\n";
    if (found!=vector<int>{1,3,56}) throw runtime_error("unexpected solutions");
}
