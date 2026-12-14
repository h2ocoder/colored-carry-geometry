// Enumerate all admissible histories sharing two past observations.
// For the exact box, lattice proof and overflow bounds see Three-windows.md.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>

#ifdef NDEBUG
#error "The certificate requires assertions."
#endif

using I = __int128_t;
constexpr I H = I(1)<<64, X = 8780560539440286595ULL;
constexpr I Y = 5786989679856511943ULL, Z = 11442065482382244443ULL;
constexpr I A = 12157665459056928801ULL; // 3^40
constexpr I scale = 1408;
constexpr I U = 24401770624, V = 137719707859, W = 180026046464, R = -48352275248;

std::string number(I x) {
    return x < 10 ? std::string(1, char(x+'0')) : number(x/10)+char(x%10+'0');
}

struct Block { I off; int power, odd; };
std::array<Block,65536> tab;

I raw(I x, int k, int &odd, I &minimum) {
    odd = 0;
    for (int j = 0; j < k; ++j) {
        minimum = std::min(x,minimum);
        if (x%2) {
            x = 3*x+1;
            ++odd;
        }
        x /= 2;
    }
    return x;
}

// A full input period of length 2^16 has odd-count-dependent stride.
I run64(I x, int &odd) {
#ifdef DIRECT_STEPS
    I low = H;
    return raw(x,64,odd,low);
#else
    odd = 0;
    for (int i = 0; i < 4; ++i) {
        const auto &p = tab[unsigned(x)&65535];
        odd += p.odd;
        x = (x>>16)*p.power + p.off;
    }
    return x;
#endif
}

void audit(int b) {
    const I M = I(1)<<b, carry = H*Y-A*X;
    // Invert the 2 by 2 basis on the square of radius scale*H/M.
    const int imax = int((W-R)/M), jmax = int((U+V)/M);
    int points = 0, first = 0, last = 0;
    std::cout << "past_bits " << b << " limits " << imax << " " << jmax << "\n";
    for (int i = -imax; i <= imax; ++i) {
        for (int j = -jmax; j <= jmax; ++j) {
            I x = X + M*((i*U+j*W)/scale);
            if (x < H/64 || x > H) continue;
            I err = carry - M*(i*V+j*R);
            if (err < 0 || err > scale*H) continue;
            ++points;
            int n, m;
            I y = run64(x,n);
            if (n != 40 || y > H || (y-Y)%M) continue;
            ++first;
            I z = run64(y,m);
            if (m != 41 || z > H) continue;
            I low = H;
            assert(raw(x,64,n,low) == y && n == 40);
            assert(raw(y,64,m,low) == z && m == 41);
            if (low < H/64) continue;
            ++last;
            std::cout << "  " << number(x) << " " << number(y) << " " << number(z) << " ";
            if (z == Z) std::cout << "reference\n";
            else {
                int bits = 0;
                for (I diff = z-Z; diff%2 == 0; diff /= 2) ++bits;
                std::cout << "common_bits " << bits << "\n";
            }
        }
    }
    std::cout << "points " << points << " first_matches " << first
              << " histories " << last << "\n";
}

int main() {
    // Membership and determinant certify a full basis, regardless of
    // how the short vectors were found.
    assert(U%scale == 0 && W%scale == 0);
    assert((A*(U/scale)-V)%H == 0 && (A*(W/scale)-R)%H == 0);
    assert(V*W-U*R == scale*H);
    for (int i = 0; i < 65536; ++i) {
        auto &p = tab[i];
        I low = H;
        p.off = raw(i,16,p.odd,low);
        p.power = 1;
        for (int j = 0; j < p.odd; ++j) p.power *= 3;
    }
    for (int b = 30; b >= 25; --b) audit(b);
}
