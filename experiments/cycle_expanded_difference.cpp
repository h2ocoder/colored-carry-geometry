// Forward difference exclusion for cycle_expanded_difference.py.
// Compile with C++17, unsigned __int128 and assertions enabled.
#ifdef NDEBUG
#error "enable assertions"
#endif
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>

using U = std::uint64_t;
using M = std::uint32_t;
using Wide = unsigned __int128;

static_assert(sizeof(int)>=4);

struct Unit {
    int length, factor;
    std::vector<int> offsets;
};

const std::map<char,Unit> units{
    {'2',{2, 3,{1,2}}},
    {'3',{3, 9,{5,7,10}}},
    {'5',{5,27,{23,29,31,37,38,46,49,58}}}
};

// For each possible residue r, compute all outputs as offsets from
// floor(r*factor / 2^length). Translating r by 2^length adds factor.
struct Table {
    int length=0, factor=1, blocks=0;
    std::vector<M> masks;

    Table(const std::string &group) {
        for (char c: group) {
            auto &unit = units.at(c);
            length += unit.length;
            assert(length <= 13);
            factor *= unit.factor;
            blocks += c=='5' ? 2 : 1;
        }
        assert(length>0);
        masks.resize(1<<length);
        std::vector<int> current, next;
        for (int r=0; r<(1<<length); ++r) {
            current.assign(1,r);
            for (char c: group) {
                auto &unit = units.at(c);
                next.clear();
                for (int d: current) {
                    assert(-1000000 < d && d < 1000000);
                    for (int a: unit.offsets)
                        for (int b: unit.offsets) {
                            int t = d*unit.factor+a-b;
                            if (t % (1<<unit.length)==0)
                                next.push_back(t/(1<<unit.length));
                        }
                }
                std::sort(next.begin(),next.end());
                next.erase(std::unique(next.begin(),next.end()),next.end());
                current.swap(next);
                if (current.empty()) break;
            }
            for (int d: current) {
                int bit = d-((r*factor)>>length)+16;
                assert(0 <= bit && bit < 32);
                masks[r] |= M(1)<<bit;
            }
        }
    }
};

struct Packet {
    const Table &tab;
    Wide slope;

    Wide advance(U k, U &base, Wide current) const {
        Wide next = 0;
        U center = U((slope*k)>>64);
        while (current) {
            // current contains offsets relative to base, shifted by 64.
            unsigned position = U(current) ? __builtin_ctzll(U(current))
                                           : 64+__builtin_ctzll(U(current>>64));
            U d = base+position-64;
            current &= current-1;
            M mask = tab.masks[d & (tab.masks.size()-1)];
            if (!mask) continue;
            // floor(d*factor / 2^length) is needed only modulo 2^32.
            M shift = M(((d*tab.factor)>>tab.length)-center+80);
            assert(0 < shift && shift < 160);
            if (shift >= 32) {
                Wide bits = Wide(mask)<<(shift-32);
                assert((bits>>(shift-32))==mask);
                next |= bits;
            } else {
                M bits = mask>>(32-shift);
                assert((bits<<(32-shift))==mask);
                next |= bits;
            }
        }
        base = center;
        return next;
    }
};

struct Search {
    std::vector<Packet> steps;
    int peak = 0;

    void finish(U k, U base, Wide cur, unsigned i, int elapsed) {
        for (; i < steps.size() && cur; ++i) {
            elapsed += steps[i].tab.blocks;
            cur = steps[i].advance(k,base,cur);
        }
        assert(!cur);
        peak = std::max(peak,elapsed);
    }

    // The represented k are k0+t*step, 0 <= t < size. Their differences
    // have common offset mask cur and centers base0+t*stride.
    U exclude(U k0, U step, U size, U base0, U stride,
              Wide cur = Wide(1)<<64, unsigned i = 0, int elapsed = 0) {
        assert(i < steps.size());
        auto &packet = steps[i];
        U split = U(1)<<packet.tab.length;
        if (size <= split) {
            for (U t=0; t<size; ++t)
                finish(k0+t*step,base0+t*stride,cur,i,elapsed);
            return size;
        }
        elapsed += packet.tab.blocks;
        peak = std::max(peak,elapsed);
        U killed = 0;
        for (U t=0; t<split; ++t) {
            U k = k0+t*step, base = base0+t*stride;
            Wide next = packet.advance(k,base,cur);
            U count = (size-1-t)/split+1;
            if (!next) killed += count;
            else killed += exclude(k,step*split,count,base,stride*packet.tab.factor,
                                   next,i+1,elapsed);
        }
        assert(killed == size);
        return killed;
    }
};

int main() {
    std::map<std::string,Table> cache;
    U top,stride,total=0;
    int count, jobs=0, peak=0;
    while (std::cin >> top >> stride >> count) {
        Search search;
        for (int i=0; i<count; ++i) {
            std::string group;
            U hi,lo;
            std::cin >> group >> hi >> lo;
            assert(std::cin);
            auto entry = cache.try_emplace(group,group);
            search.steps.push_back({entry.first->second,(Wide(hi)<<64)|lo});
        }
        ++jobs;
        total += search.exclude(1,1,top,stride,stride);
        peak = std::max(peak,search.peak);
    }
    assert(std::cin.eof());
    std::cout << jobs << ' ' << total << ' ' << peak << '\n';
}
