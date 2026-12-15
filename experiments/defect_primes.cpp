// Trial division of the first exceptional denominator up to the displacement cap.
// g++ -O3 -std=c++17 experiments/defect_primes.cpp -o /tmp/defect-primes
#include <cstdint>
#include <iostream>
#include <vector>

using u64 = std::uint64_t;
constexpr u64 N = 10439860591ULL, S = 6586818670ULL;
constexpr int limit = 1120000000;
static_assert(u64(limit) * limit < UINT64_MAX);

u64 power(u64 x, u64 n, u64 p) {
    u64 y = 1;
    while (n) {
        if (n & 1) y = (y*x)%p;
        x = (x*x)%p;
        n >>= 1;
    }
    return y;
}

int main() {
    std::vector<bool> composite(limit/2);
    for (int i=3; i<=limit/i; i+=2)
        if (!composite[i/2])
            for (int j=i*i; j<limit; j+=2*i) composite[j/2]=true;
    u64 tested = 1; // 2 never divides the odd denominator
    for (int i=3; i<limit; i+=2) {
        if (composite[i/2]) continue;
        ++tested;
        if (power(2,N,i)==power(3,S,i))
            std::cout << "factor " << i << std::endl;
    }
    std::cout << "primes below " << limit << ": " << tested << '\n';
}
