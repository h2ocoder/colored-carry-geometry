// Independent of the Python image sets and memoization. Follow every
// trajectory to 1, counting visits in [1,M] even after excursions outside.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <set>

int main() {
    using U = std::uint64_t;
    constexpr U M = 1000000;
    U best = 2, first = 1, ties = 2, longest = 0, peak = 0;
    std::set<U> image;
    for (U n = 1; n <= M; ++n) {
        U x = n, inside = 0, k = 0;
        while (x != 1) {
            inside += x <= M;
            peak = std::max(peak, x);
            if (x > (std::numeric_limits<U>::max()-1)/3 || k >= 400)
                return 1;
            x = (x % 2 == 0) ? x/2 : (3*x+1)/2;
            if (++k == 274) image.insert(x);
        }
        if (k < 274) image.insert((274-k)%2 == 0 ? 1 : 2);
        longest = std::max(longest, k);
        // Every input >1 hits 2 before 1. Starting at 1 still visits 2.
        const U count = (n == 1 ? 2 : inside + 1);
        if (count > best) {
            first = n;
            best = count;
            ties = 1;
        } else if (count == best && n > 2) {
            ++ties;
        }
    }
    std::cout << "maximum=" << best << " first=" << first << " ties=" << ties
              << " longest_to_one=" << longest << " peak=" << peak
              << " rank274=" << image.size() << '\n';
    return !(best == 224 && first == 869889 && image.size() == 19);
}
