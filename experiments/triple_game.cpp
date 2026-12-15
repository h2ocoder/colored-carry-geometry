// Exact finite game for three aligned Collatz trajectories.
// See research/Triple-game.md for the proof and reproduction commands.
// The final independent check uses unpadded coordinates and direct moves.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <stdexcept>
#include <vector>

using namespace std;
using Byte = uint8_t;
constexpr int cap = 63, odd_gain = 4, even_cost = 7;
constexpr int levels = cap + 1;
constexpr Byte impossible = 127;
constexpr int states = 16*16*16*16;
static_assert(impossible - odd_gain > cap && impossible + even_cost <= 255);

struct Step {
    int state;
    int dx, dy, dz;
};
using Rules = array<array<Step, 4>, 2>;

int gain(int bit) {return bit ? odd_gain : -even_cost;}

Step transition(int state, int p, int extra) {
    // y = A*x + b, z = B*x + c. The two lifts of each offset
    // are chosen before the controller chooses the low bit p of x.
    int A = 2*((state/256)%16)+1, B = 2*(state/4096)+1;
    int b = state%16 + 16*(extra%2);
    int c = (state/16)%16 + 16*(extra/2);
    int q = (p+b)%2, r = (p+c)%2;
    int inv = p ? 11 : 1; // inverse of 3^p modulo 32
    int a1 = A*(1+2*q)*inv%32, b1 = B*(1+2*r)*inv%32;
    int u = (1+2*q)*b + q - a1*p;
    int v = (1+2*r)*c + r - b1*p;
    if (u%2 != 0 || v%2 != 0) throw logic_error("invalid lift");
    int next = (u/2+32)%16 + 16*((v/2+32)%16) + 256*(a1/2) + 4096*(b1/2);
    return {next, gain(p), gain(q), gain(r)};
}

// Minimum z-credit as a function of the two other credits.
// Pad the y row for negative or excess y, so a move shifts the row.
// Padding is used only to find a candidate invariant.
constexpr int width = even_cost + levels + odd_gain;
struct Table {
    Byte row[levels][width];
    int read(int i, int j) const {return row[i][even_cost+j];}
    void pad(int i) {
        Byte *p = row[i];
        fill_n(p, even_cost, impossible);
        fill_n(p+even_cost+levels, odd_gain, p[even_cost+cap]);
    }
};

bool update(const vector<Table>& old, Table& next, int state, const Rules& rules) {
    Byte invalid[width];
    fill_n(invalid, width, impossible);
    bool changed = false;
    // List the four choices costing z seven first, then their four
    // alternatives gaining z four. Both groups use the same lift order.
    const int swap_choice = rules[0][0].dz > 0;
    for (int x = 0; x < levels; ++x) {
        const Byte *rows[8];
        for (int j = 0; j < 8; ++j) {
            auto m = rules[(j/4)^swap_choice][j%4];
            int nx = x+m.dx;
            const Byte *base = nx<0 ? invalid : old[m.state].row[min(nx,cap)];
            rows[j] = base+even_cost+m.dy;
        }
        Byte *out = next.row[x]+even_cost;
        for (int y = 0; y < levels; ++y) {
            Byte required = 0;
            for (int h = 0; h < 4; ++h) {
                Byte left = rows[h][y]+even_cost;
                Byte right = max(rows[h+4][y],Byte(odd_gain))-odd_gain;
                required = max(required,min(left,right));
            }
            out[y] = required>cap ? impossible : required;
        }
        next.pad(x);
        if (memcmp(out,old[state].row[x]+even_cost,levels) != 0) changed = true;
    }
    return changed;
}

// Independently verify that (i) every state accepts the full cap and
// (ii) every admitted triple has an admitted reply to every lift.
// It suffices to check the smallest admissible z for each x,y.
// A larger z can use the same moves because min(z+dz,cap) is monotone.
bool closed(const vector<Table>& table, int state, const Rules& rules) {
    if (table[state].read(cap,cap)>cap) return false;
    for (int x = 0; x < levels; ++x) for (int y = 0; y < levels; ++y) {
        int z = table[state].read(x,y);
        if (z>cap) continue;
        for (int h = 0; h < 4; ++h) {
            bool ok = false;
            for (int p = 0; p < 2; ++p) {
                Step s = rules[p][h];
                int a = min(cap,x+s.dx), b = min(cap,y+s.dy), c = min(cap,z+s.dz);
                if (min(a,min(b,c))>=0 && c>=table[s.state].read(a,b)) ok = true;
            }
            if (!ok) return false;
        }
    }
    return true;
}

int main() {
    vector<Table> current(states), next(states);
    vector<Rules> rules(states);
    for (int i=0; i<states; ++i) {
        for (int x=0; x<levels; ++x) current[i].pad(x);
        for (int p=0; p<2; ++p) for (int h=0; h<4; ++h)
            rules[i][p][h]=transition(i,p,h);
    }
    for (int k=1; k<=1000; ++k) {
        int changed=0;
        #pragma omp parallel for reduction(+:changed) schedule(static)
        for (int i=0; i<states; ++i)
            changed += update(current,next[i],i,rules[i]);
        swap(current,next);
        if (changed) continue;
        int failures=0, common=0;
        #pragma omp parallel for reduction(+:failures) reduction(max:common) schedule(static)
        for (int i=0; i<states; ++i) {
            if (!closed(current,i,rules[i])) ++failures;
            else {
                int n=0;
                while (current[i].read(n,n)>n) ++n;
                common=max(common,n);
            }
        }
        if (failures) throw logic_error("invariant check failed");
        // Directly check the claimed common equal-credit starting state.
        for (int i=0; i<states; ++i)
            if (current[i].read(common,common)>common)
                throw logic_error("initial credit check failed");
        cout<<"states "<<states<<" cap "<<cap<<" steps_to_fixed_point "<<k
            <<" equal_credit "<<common<<" closure_failures "<<failures<<'\n';
        return 0;
    }
    throw logic_error("unresolved game");
}
