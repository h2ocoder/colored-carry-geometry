// Enumerate every positive x < 2^bits, filtering by the multiplier at all
// prefixes. The first 20 decisions are shared among lifts of a residue.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>

using u64 = uint64_t;
using wide = unsigned __int128;
constexpr int block = 20, period = 22, last = 154, mod = 385;
constexpr int offsets[] = {20, 24, 28, 30, 32};
using Histogram = std::array<u64, mod>;
using Batch = std::array<Histogram, last/period+1>;
std::array<Batch, 5> totals{};

int main(int argc, char **argv) {
    assert(argc == 2);
    int bits = std::stoi(argv[1]);
    assert(bits >= block && bits <= 32);
    std::array<int, last+1> floor{};
    for (auto &f : floor) if (!(std::cin >> f)) return 2;
    const u64 stride = u64(1) << block;
    const u64 bound = u64(1) << bits;
    u64 classes = 0, starts = 0;
    for (u64 r = 1; r < stride; r += 2) {
        u64 y = r, mul = 1;
        int s = 0;
        bool keep = true;
        for (int i=1; i<=block; i++) {
            if (y&1) { ++s; y = (3*y+1)/2; mul *= 3; }
            else y /= 2;
            if (s < floor[i]) { keep = false; break; }
        }
        if (!keep) continue;
        classes++;
        // Each higher lift adds mul to the current value.
        u64 shifted = y;
        for (u64 seed = r; seed < bound; seed += stride, shifted += mul) {
            starts++;
            wide state = shifted;
            int count = s;
            for (int i = block+1; i<=last; ++i) {
                if (state&1) { ++count; state = (3*state+1)/2; }
                else state /= 2;
                if (count < floor[i] || count > 98) break;
                if (i >= 44 && i%period == 0 && count == 14*(i/period)) {
                    assert(state > seed);
                    int a = (state-seed) % mod;
                    for (int j=0; j<5; ++j)
                        if (seed < (u64(1)<<offsets[j]))
                            ++totals[j][i/period][a];
                }
            }
        }
    }
    assert(starts == classes*(bound/stride));
    std::cout << classes << " " << starts << "\n";
    for (int j=0; j<5; ++j) if (offsets[j]<=bits)
        for (int k=2; k<=last/period; ++k) {
            std::cout << offsets[j] << " " << k;
            for (auto v : totals[j][k]) std::cout << " " << v;
            std::cout << "\n";
        }
}
