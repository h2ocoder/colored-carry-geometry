// Independent of indegree peeling. Output all depths as little-endian
// 32-bit words, in order of target 1..H. Compare sha256sum with Python.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <limits>
#include <vector>

int main() {
    constexpr unsigned H = 1000000;
    using U = std::uint64_t;
    std::vector<unsigned> depth(H+1,0);
    for (unsigned n=1; n<=H; ++n) {
        U x=n;
        unsigned prior=0;
        for (unsigned t=0; x!=1; ++t) {
            if (t>=400 || x>(std::numeric_limits<U>::max()-1)/3) return 1;
            if (x<=H) {
                depth[x]=std::max(depth[x],prior);
                ++prior;
            }
            x=(x%2==0) ? x/2 : (3*x+1)/2;
        }
    }
    depth[1]=depth[2]=H;
    for (unsigned y=1; y<=H; ++y)
        for (unsigned b=0; b<32; b+=8)
            if (std::putchar((depth[y]>>b)&255)==EOF) return 2;
    return std::fflush(stdout)!=0;
}
