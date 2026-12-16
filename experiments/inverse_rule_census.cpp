// g++ -std=c++17 -O3 -Wall -Wextra inverse_rule_census.cpp -o inverse_rule_census
// ./inverse_rule_census      # All depths 1..27, assertions required
// Count inclusion-minimal conflicts of natural first-O groups, for q >= 1.
// A path must stay strictly above its target and avoid multiples of three.
// The census uses sufficiently large targets in each ternary class.
#ifdef NDEBUG
#error Enable assertions for this certificate.
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;

constexpr int limit = 27;
using Mask = uint32_t;
using Counts = array<int, limit>; // index e-1 for first O at step e
struct Event { int at, change; }; // signed first-O position
struct Summary {
    Counts best{};                 // maximum of each branch
    vector<Mask> faces;            // inclusion-maximal simultaneous winners
    int joint = 0;                 // max total including the all-D path
};

int depth, levels, power3[20];
int64_t inverse2;
Mask all;
Counts current{};
vector<Event> events;
size_t cursor;
int64_t conflicts[limit+1]{}, words;
int direct_checks = 0;

int reverse_digits(int x, int n) {
    int out = 0;
    while (n--) { out = 3*out + x%3; x /= 3; }
    return out;
}

// Reverse map after i steps is (2^i*m - carry)/3^r.
// All proper prefix multipliers must exceed 1. This suffices for the
// strict comparisons at large m, since finitely many carries are involved.
void generate(int i, int r, int64_t carry, int e) {
    if (i && power3[r] >= (1<<i)) return;
    if (i < depth) {
        generate(i+1, r, 2*carry, e);
        generate(i+1, r+1, 2*carry+power3[r], e ? e : i+1);
        return;
    }
    if (!r) return; // all-D contributes the constant one
    ++words;
    // The low r digits must match carry / 2^depth. The next digit
    // must differ to make the ancestor a unit. In reversed ternary order
    // take the parent interval minus the forbidden child interval.
    int a = int(carry*inverse2 % power3[r+1]);
    int block = power3[levels-r-1];
    int left = reverse_digits(a,r)*3*block;
    int banned = reverse_digits(a,r+1)*block;
    int end = left + 3*block;
    if (left < banned) {
        events.push_back({left,e});
        events.push_back({banned,-e});
    }
    if (banned+block < end) {
        events.push_back({banned+block,e});
        events.push_back({end,-e});
    }
}

void insert_face(vector<Mask>& faces, Mask w) {
    for (Mask v : faces) if ((v&w) == w) return;
    faces.erase(remove_if(faces.begin(), faces.end(),
                          [w](Mask v){return (v&w)==v;}), faces.end());
    faces.push_back(w);
}

// A minimal conflict K is contained in no winning face, but deleting
// any one of its members makes it contained in some winning face.
bool minimal(const vector<Mask>& faces, Mask k) {
    Mask witnessed = 0;
    for (Mask v : faces) {
        Mask missing = k & ~v;
        if (!missing) return false;
        if (!(missing & (missing-1))) witnessed |= missing;
    }
    return witnessed == k;
}

void tally(const Summary& z) {
    int separate = 1+accumulate(z.best.begin(),z.best.end(),0);
    assert(z.joint <= separate);
    assert((z.joint == separate) == (z.faces.size()==1 && z.faces[0]==all));
    if (z.faces.size()<2) return;
    Mask active = 0;
    for (Mask v : z.faces) active |= all ^ v;
    for (Mask k=active; k; k=(k-1)&active) {
        int size = __builtin_popcount(k);
        // A different face must witness each single deletion.
        if (size>=2 && size<=int(z.faces.size()) && minimal(z.faces,k))
            ++conflicts[size];
    }
}

void update(int start) {
    while (cursor<events.size() && events[cursor].at==start) {
        int c = events[cursor++].change;
        current[abs(c)-1] += c>0 ? 1 : -1;
    }
}

// Recursively sweep all lifts m = a mod 3^q. If there are no event
// boundaries inside this interval every descendant has constant counts.
Summary visit(int q, int a, int start) {
    int width = power3[levels-q];
    update(start);
    if (cursor==events.size() || events[cursor].at>=start+width)
        return {current,{all},1+accumulate(current.begin(),current.end(),0)};
    assert(q<levels);
    Summary child[3], z;
    for (int t=0;t<3;++t) {
        child[t]=visit(q+1,a+t*power3[q],start+t*(width/3));
        z.joint=max(z.joint,child[t].joint);
        for (int i=0;i<depth;++i) z.best[i]=max(z.best[i],child[t].best[i]);
    }
    if (q<1) return z;
    assert(a%3);
    for (const auto& h : child) {
        Mask eligible = 0;
        for (int i=0;i<depth;++i)
            if (h.best[i]==z.best[i]) eligible |= 1u<<i;
        for (Mask v : h.faces) insert_face(z.faces,v & eligible);
    }
    tally(z);
    if (a==4 && ((depth==10 && q==2) || (depth==17 && q==6))) {
        assert(minimal(z.faces,(1u<<1)|(1u<<5)|(1u<<7)));
        assert(z.joint==(depth==10 ? 16 : 113));
        ++direct_checks;
    }
    return z;
}

// Independent actual, positive-integer inverse search at two witnesses.
void direct(int64_t x, int64_t m, int i, int e, Counts& out) {
    if (i==depth) { if (e) ++out[e-1]; return; }
    direct(2*x,m,i+1,e,out);
    if ((x%9==2 || x%9==8) && (2*x-1)/3>m)
        direct((2*x-1)/3,m,i+1,e ? e : i+1,out);
}

void compare_lifts(int q) {
    assert(levels-q==5);
    for (int i=0;i<243;++i) {
        int m=4+power3[q]*(3+4*i);
        assert(m%4==3);
        Counts raw{}, actual{};
        int loc=reverse_digits(m,levels);
        for (auto event : events) {
            if (event.at>loc) break;
            int c=event.change;
            raw[abs(c)-1] += c>0 ? 1 : -1;
        }
        direct(m,m,0,0,actual);
        assert(raw==actual);
    }
}

int main() {
    power3[0]=1;
    for (int i=1;i<20;++i) power3[i]=3*power3[i-1];
    cout<<"depth words_excluding_all_D pairs triples larger\n";
    int64_t all_pairs=0, all_triples=0, all_larger=0;
    for (depth=1;depth<=limit;++depth) {
        levels=1;
        while (power3[levels]<(1<<depth)) ++levels;
        // At depth <=27, 3^levels <= 3^18, and carry <= depth*2^depth.
        // Thus the product with inverse2 fits signed 64 bits.
        inverse2=1;
        for (int i=0;i<depth;++i)
            inverse2=(inverse2+(inverse2%2)*power3[levels])/2;
        all=(1u<<depth)-1;
        events.clear();
        events.reserve(1u<<depth);
        words=0;
        cursor=0;
        current.fill(0);
        fill(begin(conflicts),end(conflicts),0);
        generate(0,0,0,0);
        sort(events.begin(),events.end(),[](Event u, Event v){return u.at<v.at;});
        visit(0,0,0);
        update(power3[levels]); // right endpoint of the full interval
        assert(cursor==events.size());
        assert(current==Counts{});
        if (depth==10 || depth==17) compare_lifts(depth==10 ? 2 : 6);
        auto larger=accumulate(conflicts+4,conflicts+limit+1,int64_t(0));
        all_pairs+=conflicts[2]; all_triples+=conflicts[3]; all_larger+=larger;
        cout<<depth<<' '<<words<<' '<<conflicts[2]<<' '<<conflicts[3]<<' '<<larger<<'\n';
    }
    cout<<"Minimal conflicts by size (2, 3, >=4) "<<all_pairs<<' '<<all_triples<<' '<<all_larger<<'\n';
    assert(direct_checks==2);
    cout<<"Verified both triples and all 486 direct lifts.\n";
}
