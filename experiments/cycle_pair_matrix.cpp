// Local certificate for research/Cycle-general-pairs.md.
// Compile with g++ -O3 -std=c++17 and assertions enabled.
#ifdef NDEBUG
#error Assertions are required
#endif
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>

using I = std::int64_t;
constexpr int k = 7;
constexpr I weights[k][k] = {
    {7324, 20289, 23292, 20068, 100000, 23218, 50000},
    {20289, 6786, 19268, 57224, 19740, 100000, 38390},
    {23292, 19268, 6620, 100000, 100000, 42775, 30095},
    {20068, 57224, 100000, 6293, 21108, 22072, 38353},
    {100000, 19740, 100000, 21108, 5846, 100000, 29329},
    {23218, 100000, 42775, 22072, 100000, 5664, 29300},
    {50000, 38390, 30095, 38353, 29329, 29300, 15365}
};
constexpr I mult[k] = {1, 1, 1, 1, 1, 1, 2};
constexpr I c = 4380;  // c/100000 is the lower bound
constexpr I grid = I(1) << 28;
I visited = 0;
int peak = 0;

struct Vertex { I coord[k]; };

void differences() {
    // 58 and 31 belong to a single group, with both copies counted.
    constexpr int C[8] = {29, 37, 49, 38, 46, 23, 58, 31};
    I sums[27] = {};
    for (int i=0; i<8; ++i)
        for (int j=0; j<8; ++j)
            sums[(C[i]-C[j]+54)%27] += weights[std::min(i,6)][std::min(j,6)];
    for (I s: sums) assert(s <= 100000);
}

bool certified(const Vertex *b) {
    // One tangent per coordinate, common to all vertices. The square
    // root only selects a candidate. Every inequality is integer.
    I t[k];
    for (int i=0; i<k; ++i) {
        I x = 0;
        for (int j=0; j<k; ++j) x += b[j].coord[i];
        t[i] = I(std::sqrt(double(x/(mult[i]*k))));
        assert(t[i]>=0 && mult[i]*k*t[i]*t[i]<=x);
    }
    for (int h=0; h<k; ++h) {
        // Scale each tangent by 2^43. Sum of absolute values <= 4*2^42.
        I v[k];
        for (int i=0; i<k; ++i)
            v[i] = t[i]*(3*b[h].coord[i]-mult[i]*t[i]*t[i]);
        I sum = 0;
        for (int j=0; j<k; ++j) {
            I y = 0;
            for (int i=0; i<k; ++i) y += v[i]*weights[i][j];
            if (y<=0) return false;
            // Floor the denominator, round the quotient up at 16 bits.
            const I d = y>>32, a = c<<11;
            if (d<a) return false;
            sum += mult[j]*(1+((a*a)<<16)/(d*d));
        }
        if (sum > (1<<16)) return false;
    }
    return true;
}

void solve(Vertex *b, int depth=0) {
    ++visited;
    peak = std::max(peak, depth);
    if (certified(b)) return;
    I d = 0;
    int p = 0, q = 0;
    for (int i=0; i<k; ++i)
        for (int j=i+1; j<k; ++j) {
            I e = 0;
            for (int h=0; h<k; ++h) {
                I v = b[i].coord[h]-b[j].coord[h];
                e += v*v;
            }
            if (e>d) { d=e; p=i; q=j; }
        }
    assert(d>0);
    Vertex x=b[p], y=b[q], mid;
    for (int h=0; h<k; ++h) {
        I e = x.coord[h]+y.coord[h];
        assert(e%2==0);
        mid.coord[h]=e/2;
    }
    b[p]=mid; solve(b,depth+1); b[p]=x;
    b[q]=mid; solve(b,depth+1); b[q]=y;
}

int main() {
    differences();
    Vertex b[k] = {};
    for (int i=0; i<k; ++i) b[i].coord[i]=grid;
    solve(b);
    std::cout << "Reverse constant " << c << "/100000, simplices "
              << visited << ", maximum depth " << peak << "\n";
}
