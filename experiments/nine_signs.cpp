// Finite certificate for the nine variable times preceding an exposed minimum.
// Build and run with
//   g++ -std=c++17 -O3 nine_signs.cpp -o nine_signs && ./nine_signs
//
// A code is an integer in [0,511]. Bit 0 records the time A-2, bit 1
// records A-5, and so on. The anchor x has positive sign. A companion
// with negative sign contributes 1-e instead of e. Equal numbers of
// complements on the two sides of an equality cancel their constants.
//
// For every x and every support of more than 12 codes, some ordered
// triple from the support (repetitions allowed), with a choice of signs,
// is incompatible with EVERY rival, even allowing its count at each
// position to vary independently from 0 to 4. Repeated codes require
// sufficient multiplicity when this lemma is used for distinct starts.
// This file checks a local implication from the reverse carry bound.
// The existence of the indicated history and the bound are hypotheses.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <utility>
#include <vector>

namespace {
constexpr int length = 9;
constexpr int codes = 1 << length;
constexpr int half = codes / 2;
constexpr int full = codes - 1;
constexpr int center = 12;
constexpr int count_words = 1953125;  // 5^9
// The tenth position is just the input to the earliest tested update.
constexpr std::array<int, 10> lag = {2,5,8,10,13,16,18,21,24,27};
constexpr std::array<int, 10> gap = {2,3,3,2,3,3,2,3,3,3};
constexpr std::array<int, 10> cap = {48,40,32,48,40,32,48,40,32,32};

void require(bool ok, const char* message) {
    if (!ok) {
        std::cerr << "Failed check: " << message << '\n';
        std::exit(1);
    }
}

// Rigorous enclosures of scale*log((q+1)/(q-1)) using
// sum_{j>=0} 2 / ((2j+1) q^(2j+1)). Each rounded term misses <1.
// At the first zero numerator the whole omitted tail is < 1/(1-q^-2) < 2.
using Int = std::int64_t;
std::pair<Int,Int> logs(Int q) {
    constexpr Int scale = 100000000000LL;
    Int term = (2 * scale) / q, sum = 0, j = 0;
    while (term > 0) {
        sum += term / (2*j + 1);
        term /= q*q;
        ++j;
    }
    return {sum, sum+j+2};
}

// For 0 <= z_A <= 0.0123 and beta <= W <= beta+0.0123 the indicated
// positions and reverse caps do not change. This also covers enlarging
// a smaller variable interval to [0,beta]. Values of beta are scaled
// by 10^6. All expressions checked at endpoints are affine in beta.
void check_geometry() {
    constexpr Int scale = 1000000;
    constexpr Int lo = 369070, hi = 369071, eta = 12300;
    const auto l2 = logs(3), l3 = logs(2);
    require(l2.second*scale < (scale-lo)*l3.first, "beta lower bound");
    require(l2.first*scale > (scale-hi)*l3.second, "beta upper bound");
    for (Int beta : {lo,hi}) {
        const Int a = scale - 2*beta, c = 3*beta - scale;
        int i = 0, previous_lag = 0;
        for (int t = 1; t <= lag.back(); ++t) {
            // Keep the integer part fixed throughout the interval for beta.
            const Int k = 1 + (t*lo)/scale;
            const Int z = k*scale - t*beta;
            require(0 < z && z+eta < scale, "phase wrap");
            if (z > beta+eta) continue;
            require(z+eta < beta && z > eta, "ordinary return interval");
            require(i <= length && t == lag[i], "variable positions");
            require(t-previous_lag == gap[i], "return length");
            const int bound = z >= a ? 48 : (z >= a-c ? 40 : 32);
            if (bound == 32) require(z+eta < a-c, "low cap interval");
            if (bound == 40) require(z+eta < a, "middle cap interval");
            require(bound == cap[i], "reverse cap");
            previous_lag = t;
            ++i;
        }
        require(i == length+1, "position count");
    }
}

// Mask bit 12+s represents D=2^gap*s at the current variable position.
// Each q in {0,...,4} is the sum of the four chosen (possibly complemented)
// digits. A rival may choose r independently at every position. The update
// from the earlier position is D = 3^k * s_earlier + q - r.
// For a gap of 2 or 3, k is respectively 1 or 2.
using Mask = std::uint32_t;
Mask backwards[length][5][25] = {};
std::array<unsigned char,count_words> possible = {};
std::array<int,codes> base5 = {};

Mask bit(int s) {
    require(-center <= s && s <= center, "state range");
    return Mask{1} << (center+s);
}

void extend(int i, Mask states, int prefix) {
    if (states == 0) return;
    if (i == length) {
        possible[prefix] = 1;
        return;
    }
    for (int q = 0; q <= 4; ++q) {
        Mask earlier = 0;
        for (int j=0; j<=2*center; ++j)
            if (states & (Mask{1} << j)) earlier |= backwards[i][q][j];
        extend(i+1, earlier, 5*prefix+q);
    }
}

void prepare() {
    for (int i = 0; i < length; ++i) {
        const int coeff = gap[i+1] == 2 ? 3 : 9;
        for (int s = -center; s <= center; ++s) {
            const int d = s*(1 << gap[i]);
            if (std::abs(d) > cap[i]) continue;
            for (int q = 0; q <= 4; ++q) {
                for (int r = 0; r <= 4; ++r) {
                    const int num = d-q+r;
                    if (num % coeff != 0) continue;
                    const int p = num/coeff;
                    if (std::abs(p)*(1 << gap[i+1]) <= cap[i+1])
                        backwards[i][q][center+s] |= bit(p);
                }
            }
        }
    }
    // At A there is one exposed correction. Even D_A and the two-step
    // multiplier 3/4 force D_(A-2) = 4 (mod 8), independent of its sign.
    Mask initial = 0;
    for (int s = -11; s <= 11; s += 2) initial |= bit(s);
    extend(0,initial,0);
    for (int x = 0; x < codes; ++x)
        for (int i=0; i<length; ++i) base5[x] = 5*base5[x] + ((x >> i)&1);
    require(4*base5[full]+1 == count_words, "base-five indexing");
}

// A triple survives exactly when all eight sign choices still allow a
// predecessor chain. Base-five digitwise addition has no overflow here.
bool survives(int x, int a, int b, int c) {
    for (int u : {a,a^full})
        for (int v : {b,b^full})
            for (int w : {c,c^full})
                if (!possible[base5[x]+base5[u]+base5[v]+base5[w]]) return false;
    return true;
}

// Quotient the companion codes by complementation, already allowed by
// the sign choices. Search all supports whose EVERY triple survives,
// including repetitions. Singleton and pair tests exhaust the repeated
// cases. During branching, the new code is checked against every pair
// of distinct earlier codes by filtering the remaining candidates.
struct Search {
    bool pair_ok[half][half] = {};
    std::vector<int> chosen, best;
    int anchor = -1;
    int largest_singleton_pool = 0;
    void branch(int x, std::vector<int> remaining) {
        if (chosen.size() > best.size()) {
            best = chosen;
            anchor = x;
        }
        while (chosen.size()+remaining.size() > best.size()) {
            const int a = remaining.back();
            remaining.pop_back();
            std::vector<int> next;
            for (int b : remaining) {
                if (!pair_ok[a][b]) continue;
                bool keep = true;
                for (int c : chosen) {
                    if (!survives(x,a,b,c)) { keep = false; break; }
                }
                if (keep) next.push_back(b);
            }
            chosen.push_back(a);
            branch(x,std::move(next));
            chosen.pop_back();
        }
    }
    void run() {
        // Check every anchor directly, including complementary anchors.
        for (int x = 0; x < codes; ++x) {
            std::vector<int> pool;
            for (int a = 0; a < half; ++a)
                if (survives(x,a,a,a)) pool.push_back(a);
            largest_singleton_pool = std::max(largest_singleton_pool,int(pool.size()));
            for (int a : pool)
                for (int b : pool)
                    if (a < b)
                        pair_ok[a][b] = pair_ok[b][a] =
                            survives(x,a,a,b) && survives(x,a,b,b);
            branch(x,std::move(pool));
        }
        require(best.size() == 6, "maximum number of complement classes");
        std::sort(best.begin(),best.end());
        std::vector<int> witness;
        for (int a : best) {
            witness.push_back(a);
            witness.push_back(a^full);
        }
        std::sort(witness.begin(),witness.end());
        for (int a : witness) for (int b : witness) for (int c : witness)
            require(survives(anchor,a,b,c), "example support");
        std::cout << "anchors checked: " << codes
                  << "\npermitted count words: " << std::count(possible.begin(),possible.end(),1)
                  << " of " << count_words
                  << "\nmaximum singleton pool (classes): " << largest_singleton_pool
                  << "\nmaximum surviving support (classes): " << best.size()
                  << "\nmaximum surviving support (codes): " << witness.size()
                  << "\nexample anchor: " << anchor << "\nexample codes:";
        for (int a : witness) std::cout << ' ' << a;
        std::cout << '\n';
    }
};
}  // namespace

int main() {
    check_geometry();
    prepare();
    Search{}.run();
}
