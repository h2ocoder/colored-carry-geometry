// Enumerate the denominators in research/Cycle-rank-certificate.md.
// Run through cycle_rank_certificate.py (C++17, GCC or Clang).
// No floating point. The Python wrapper independently checks each survivor.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>

using Small = std::uint64_t;
using Wide = unsigned __int128;
Small cap = 5000000;
bool pairs_only = false;
constexpr Wide scale = Wide(1) << 90;
constexpr Wide high = (Wide(42340979) << 64) + 479254738413615806ULL;
constexpr Wide width = 104859;
// Product of the largest prime powers with totient less than 16.
constexpr Small smooth = 16 * 9 * 5 * 7 * 11 * 13;
struct Divisor {
    Small d, u, e2, e3;
};
std::vector<Small> primes;
std::vector<Divisor> divisors;
Small visits = 0;
bool direct;

std::string decimal(Wide n) {
    if (n < 10) return std::string(1, char('0' + n));
    return decimal(n / 10) + char('0' + n % 10);
}

bool possible(Wide n) {
    // Does [n*(high-width)/scale, n*high/scale] contain an integer?
    // Unsigned wrap modulo 2^128 preserves the low 90 bits needed here.
    return ((high * n) & (scale - 1)) <= width * n;
}

void visit(Wide n, Small u, Small e2, Small e3, std::size_t first) {
    ++visits;
    if (direct) {
        if (possible(n)) std::cout << decimal(n) << '\n';
    } else if (possible(n * smooth)) {
        // An admissible denominator n*d divides n*smooth. Combine the
        // elementary symmetric sums of disjoint sets of prime powers.
        for (auto [d, a, b, c] : divisors) {
            if (!possible(n*d) || e2 + u*a + b > cap) continue;
            if (!pairs_only && e3 + e2*a + u*b + c > cap) continue;
            if (std::gcd(Small(n % d), d) == 1) std::cout << decimal(n*d) << '\n';
        }
    }
    // Adding a weight w requires e2 + u*w <= cap and
    // e3 + e2*w <= cap. The inequalities persist under deletion.
    Small limit = u ? std::min(cap, (cap - e2) / u) : cap;
    if (!pairs_only && e2) limit = std::min(limit, (cap - e3) / e2);
    if (!direct && limit < 16) return;
    for (std::size_t j = first; j < primes.size(); ++j) {
        Small p = primes[j];
        if (p >= 5 && p-1 > limit) break;
        for (Small power = p; power <= 2*cap; power *= p) {
            Small w = power - power/p;
            if (!direct && w < 16) continue;
            if (w < 4) w = 0;
            if (w > limit) break;
            // Protect the products used to check the width of the interval.
            if (n > ~Wide(0) / width / smooth / power) std::abort();
            visit(n*power, u+w, e2+u*w, e3+e2*w, j+1);
        }
    }
}

int main(int argc, char** argv) {
    for (int i = 1; i < argc; ++i) {
        const std::string option(argv[i]);
        if (option == "--direct") direct = true;
        else if (option == "--pairs-only") pairs_only = true;
        else return 2;
    }
    if (pairs_only) cap = 53831;
    std::vector<bool> composite(cap+2, false);
    for (Small p = 2; p <= cap+1; ++p) {
        if (composite[p]) continue;
        primes.push_back(p);
        for (Small i = p*p; i <= cap+1; i += p) composite[i] = true;
    }
    for (Small d = 1; d <= smooth; ++d) {
        if (smooth % d != 0) continue;
        Small u = 0, e2 = 0, e3 = 0;
        for (Small p : primes) {
            if (p > 13) break;
            Small power = 1;
            while (d % (power*p) == 0) power *= p;
            Small w = power - power/p;
            if (w < 4) continue;
            e3 += e2*w;
            e2 += u*w;
            u += w;
        }
        divisors.push_back({d, u, e2, e3});
    }
    std::cout << decimal(scale) << ' ' << decimal(high) << ' '
              << decimal(width) << ' ' << cap << ' ' << smooth << '\n';
    visit(1, 0, 0, 0, 0);
    std::cerr << "visited " << visits << (direct ? " denominators\n" : " cores\n");
}
