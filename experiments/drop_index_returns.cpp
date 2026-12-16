// Record drops from P(n) to n, C++17. No probabilistic primality tests.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>

using u64 = std::uint64_t;
using List = std::vector<int>;

void check(bool ok) {
    if (!ok) throw std::runtime_error("certificate failed");
}

// The dummy zero makes p[1]=2. Sieve entire segments up to one billion.
List primes(int limit) {
    List small, p{0};
    p.reserve(limit+1);
    for (int i=2; i<=31623; ++i) {
        bool prime=true;
        for (int d=2; d<=i/d; ++d) if (i%d==0) { prime=false; break; }
        if (prime) small.push_back(i);
    }
    const int block=1<<19;
    std::vector<unsigned char> ok(block);
    for (int a=2; a<=1000000000; a+=block) {
        int b=std::min(a+block,1000000001);
        std::fill(ok.begin(),ok.end(),1);
        for (int d: small) {
            if (d*d>=b) break;
            for (int i=std::max(d*d,(a+d-1)/d*d); i<b; i+=d) ok[i-a]=0;
        }
        for (int i=a; i<b; ++i) if (ok[i-a]) {
            p.push_back(i);
            if (int(p.size())==limit+1) return p;
        }
    }
    throw std::runtime_error("increase sieve limit");
}

struct Path {
    u64 end;
    int encountered=0;
    int k=0, s=0;
    // Stop exactly at the first state <= threshold.
    Path(int start,int threshold,int target=0): end(start) {
        while (end>u64(threshold)) {
            check(k<1000000);
            if (end%2) {
                check(end<=(std::numeric_limits<u64>::max()-1)/3);
                end=3*end+1;
                ++s;
            }
            end/=2;
            ++k;
            if (target && end==u64(target) && !encountered) encountered=k;
        }
    }
};

int drop(int n) { return int(Path(n,n-1).end); }

bool returns(int n,int y) { return y>n && Path(y,n).end==u64(n); }

void controls(const List &p) {
    List q;
    for (int i=3; p[i]<=50000; ++i) q.push_back(p[i]);
    check(q.size()==5131);
    std::array<int,5> counts{};
    std::array<int,32> shifts{};
    for (int i=0; i<int(q.size()); ++i) {
        const int n=q[i];
        // n = p[i+3], also use its two neighboring primes as indices.
        std::array<int,5> ix{n,p[i+2],p[i+4],n-1,n+1};
        for (int j=0; j<5; ++j) counts[j]+=returns(n,p[ix[j]]);
        int first=i/32*32, size=std::min(32,int(q.size())-first);
        for (int j=0; j<32; ++j) {
            int m=q[first+(i-first+j)%size];
            shifts[j]+=returns(n,p[m]);
        }
    }
    check(counts==std::array<int,5>{6,3,4,3,2});
    std::cout<<"reference, previous/next prime, index -1/+1:";
    for (int a:counts) std::cout<<" "<<a;
    std::cout<<"\ncyclic block shifts:";
    for (int a:shifts) std::cout<<" "<<a;
    std::cout<<"\n";
    check(shifts[0]==6);
    check(*std::min_element(shifts.begin()+1,shifts.end())==2);
    check(*std::max_element(shifts.begin()+1,shifts.end())==8);
    check(std::count_if(shifts.begin()+1,shifts.end(),[](int a){return a>=6;})==15);
}

int main() {
    const int limit=50000000;
    List p=primes(limit), indices, prime_indices, squares, double_squares;
    controls(p);
    List uphill;
    for (int n=2; n<=limit; ++n) {
        const int y=p[n];
        Path prefix(n,n-1,y);
        if (prefix.encountered) {
            uphill.push_back(n);
            std::cout<<"up "<<n<<" "<<y<<" "<<prefix.encountered<<"\n";
        }
        int a=int(prefix.end), b=drop(y);
        if (p[a]==b) squares.push_back(n);
        if (a>1 && b>1 && p[drop(a)]==drop(b)) double_squares.push_back(n);
        if (b<n) continue;
        Path w(y,n);
        if (w.end!=u64(n)) continue;
        indices.push_back(n);
        bool prime=std::binary_search(p.begin()+1,p.end(),n);
        if (prime) prime_indices.push_back(n);
        std::cout<<n<<(prime?"*":"")<<" P="<<y<<" k="<<w.k<<" s="<<w.s<<" drops";
        while (true) {
            std::cout<<" "<<b;
            if (b<=n) break;
            b=drop(b);
        }
        check(b==n);
        std::cout<<"\n";
    }
    check(uphill==List{3,7,27});
    check(indices.size()==35);
    check(prime_indices==List{2,5,19,23,61,227,19997,308951,1323577});
    check(squares==List{2});
    check(double_squares==List{3,71,394,1817});
    std::cout<<indices.size()<<" returns, "<<prime_indices.size()<<" prime indices\n";
    std::cout<<"double squares:";
    for (int n:double_squares) std::cout<<" "<<n;
    std::cout<<"\n";
}
