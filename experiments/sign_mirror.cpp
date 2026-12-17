// Heavy enumerations for research/Sign-mirror.md. C++17, no dependencies.
// Driven by experiments/sign_mirror.py, which compiles this file, passes exact
// integer bounds and cross-checks the output. Every mode prints one JSON object.
//
//   cycles N s lo hi      cycles of z -> (3z+q)/2^v, q = 2^N-3^s, minima in [lo,hi]
//   debut pmax            stride debuts of p and P(p) for D_s and E_s
//   templates smax p q .. matched first-drop offsets C(w1)=p*c, C(w2)=q*c
//   swapscan sign amax p q   odd a<=amax with F(pa)=pb and F(qa)=qb
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
typedef unsigned long long u64;
typedef long long i64;
typedef __int128 i128;
typedef unsigned __int128 u128;

// floor(log2(3) * 2^90), computed and re-derived by the Python driver.
static const u128 ALPHA90 = ((u128)106365032ULL << 64) | (u128)16712675829213047880ULL;

// k_s = ceil(s*log2 3) = floor(s*log2 3)+1. The two fixed-point brackets must agree.
static u64 kceil(u64 s) {
    u128 lo = ((u128)s * ALPHA90) >> 90;
    u128 hi = ((u128)s * (ALPHA90 + 1)) >> 90;
    if (lo != hi) { fprintf(stderr, "ambiguous floor at s=%llu\n", s); exit(2); }
    return (u64)lo + 1;
}

static u64 gcd64(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static u64 mulmod(u64 a, u64 b, u64 m) { return (u64)((u128)a * b % m); }
static u64 powmod(u64 a, u64 e, u64 m) { u64 r = 1 % m; a %= m; while (e) { if (e & 1) r = mulmod(r, a, m); a = mulmod(a, a, m); e >>= 1; } return r; }

// ---------------------------------------------------------------- cycles
static int mode_cycles(int argc, char** argv) {
    if (argc < 6) return 1;
    int N = atoi(argv[2]), s = atoi(argv[3]);
    u64 lo = strtoull(argv[4], 0, 10), hi = strtoull(argv[5], 0, 10);
    i128 q = ((i128)1 << N);
    { i128 t = 1; for (int i = 0; i < s; i++) t *= 3; q -= t; }
    u64 absq = (u64)(q < 0 ? -q : q);
    u64 drops = 0, repeats = 0, othermean = 0, maxodd = 0;
    struct Cyc { u64 z; u64 s, n, g; };
    vector<Cyc> found;
    const i128 LIMIT = (i128)1 << 120;
    for (u64 z0 = lo | 1; z0 <= hi; z0 += 2) {
        if (z0 % 3 == 0) continue;
        i128 y = z0, check = z0;
        u64 so = 0, no = 0, power = 1, lam = 0;
        int stop = 0; // 1 drop, 2 repeat above, 3 return
        while (true) {
            i128 w = 3 * y + q;
            if (w <= 0 || w >= LIMIT) { fprintf(stderr, "range error at %llu\n", z0); return 3; }
            int v = 0; while ((w & 1) == 0) { w >>= 1; v++; }
            y = w; so++; no += v;
            if (y < (i128)z0) { stop = 1; break; }
            if (y == (i128)z0) { stop = 3; break; }
            if (y == check) { stop = 2; break; }
            if (++lam == power) { check = y; power <<= 1; lam = 0; }
        }
        if (so > maxodd) maxodd = so;
        if (stop == 1) drops++;
        else if (stop == 2) repeats++;
        else {
            if ((u128)no * (u64)s == (u128)so * (u64)N) found.push_back({z0, so, no, gcd64(z0, absq)});
            else othermean++;
        }
    }
    printf("{\"N\":%d,\"s\":%d,\"lo\":%llu,\"hi\":%llu,\"drops\":%llu,\"repeats\":%llu,\"other_mean\":%llu,\"max_odd_steps\":%llu,\"cycles\":[",
           N, s, lo, hi, drops, repeats, othermean, maxodd);
    for (size_t i = 0; i < found.size(); i++)
        printf("%s[%llu,%llu,%llu,%llu]", i ? "," : "", found[i].z, found[i].s, found[i].n, found[i].g);
    printf("]}\n");
    return 0;
}

// ---------------------------------------------------------------- debut
static int mode_debut(int argc, char** argv) {
    if (argc < 3) return 1;
    u64 pmax = strtoull(argv[2], 0, 10);
    bool all = argc > 3 && !strcmp(argv[3], "all");
    // Enough primes to reach P(pmax): sieve generously and check.
    u64 lim = 20 * pmax + 1000;
    vector<bool> comp(lim + 1, false); vector<u64> pr;
    for (u64 i = 2; i <= lim; i++) { if (!comp[i]) { pr.push_back(i); for (u64 j = i * i; j <= lim; j += i) comp[j] = true; } }
    if (pr.size() < pmax) { fprintf(stderr, "sieve too small\n"); return 2; }
    // inc[s] = k_s - k_{s-1} for s < TAB (k_0 = 0); later steps recompute the exact ceiling.
    const u64 TAB = 1ULL << 24;
    vector<unsigned char> inc(TAB, 0);
    { u64 prev = 0; for (u64 s = 1; s < TAB; s++) { u64 k = kceil(s); inc[s] = (unsigned char)(k - prev); prev = k; } }
    // first s>=1 with r | D_s (2^k = 3^s) and with r | E_s (2^k = 2*3^s)
    auto debut = [&](u64 r, u64& dp, u64& dm) {
        dp = dm = 0; u64 t3 = 1, t2 = 1, k = 0;
        for (u64 s = 1; !(dp && dm); s++) {
            u64 step = s < TAB ? inc[s] : kceil(s) - k;
            k += step;
            t3 = t3 * 3 % r;
            t2 = (step == 1 ? t2 * 2 : t2 * 4) % r;
            if (!dp && t2 == t3) dp = s;
            if (!dm && t2 == 2 * t3 % r) dm = s;
        }
    };
    auto hitD = [&](u64 r, u64 s) { return powmod(2, kceil(s), r) == powmod(3, s, r); };
    auto hitE = [&](u64 r, u64 s) { return powmod(2, kceil(s) - 1, r) == powmod(3, s, r); };
    printf("{\"pmax\":%llu,\"rows\":[", pmax);
    u64 parents = 0, maxdeb = 0; bool first = true;
    for (u64 p : pr) {
        if (p < 5) continue; if (p > pmax) break;
        u64 q = pr[p - 1]; parents++;
        u64 a, b, c, d; debut(p, a, b); debut(q, c, d);
        maxdeb = max(maxdeb, max(max(a, b), max(c, d)));
        // joint debut equals an individual debut exactly when the later debut is a joint hit
        bool jp = (a == c) || (a < c ? hitD(p, c) : hitD(q, a));
        bool jm = (b == d) || (b < d ? hitE(p, d) : hitE(q, b));
        if (all || a == c || b == d || jp || jm) {
            printf("%s[%llu,%llu,%llu,%llu,%llu,%llu,%d,%d]", first ? "" : ",", p, q, a, c, b, d, (int)jp, (int)jm);
            first = false;
        }
    }
    printf("],\"parents\":%llu,\"max_debut\":%llu}\n", parents, maxdeb);
    return 0;
}

// ---------------------------------------------------------------- templates
// Infinite first-drop words with s ones: positions e_0=0 < e_1 < ... , e_i <= floor(i*log2 3).
static int S_; static vector<int> dmax_; static vector<u64> w3_;
static vector<pair<u64, u64>> pairs_;
static vector<unordered_map<u64, u64>> small_;   // c -> position mask, offsets divisible by p
static vector<vector<pair<u64, u64>>> large_;    // (c, mask), offsets divisible by q
static u64 words_;
static void rec(int i, int next, u64 C, u64 mask) {
    if (i == S_) {
        words_++;
        for (size_t t = 0; t < pairs_.size(); t++) {
            if (C % pairs_[t].first == 0) small_[t][C / pairs_[t].first] = mask;
            if (C % pairs_[t].second == 0) large_[t].push_back({C / pairs_[t].second, mask});
        }
        return;
    }
    for (int e = next; e <= dmax_[i]; e++) rec(i + 1, e + 1, C + (w3_[S_ - 1 - i] << e), mask | (1ULL << e));
}
static int mode_templates(int argc, char** argv) {
    if (argc < 5 || (argc - 3) % 2) return 1;
    int smax = atoi(argv[2]);
    for (int i = 3; i + 1 < argc; i += 2) pairs_.push_back({strtoull(argv[i], 0, 10), strtoull(argv[i + 1], 0, 10)});
    printf("{\"smax\":%d,\"by_s\":[", smax);
    for (int s = 1; s <= smax; s++) {
        S_ = s; dmax_.assign(s, 0); w3_.assign(s + 1, 1);
        for (int i = 1; i <= s; i++) w3_[i] = w3_[i - 1] * 3;
        for (int i = 0; i < s; i++) dmax_[i] = (int)kceil(i) - 1;      // floor(i*log2 3), 0 at i=0
        dmax_[0] = 0;
        small_.assign(pairs_.size(), {}); large_.assign(pairs_.size(), {}); words_ = 0;
        rec(1, 1, w3_[s - 1], 1ULL);
        printf("%s{\"s\":%d,\"k\":%llu,\"words\":%llu,\"matches\":[", s > 1 ? "," : "", s, kceil(s), words_);
        bool first = true;
        for (size_t t = 0; t < pairs_.size(); t++) {
            vector<pair<u64, u64>>& L = large_[t]; sort(L.begin(), L.end());
            for (auto& cm : L) {
                auto it = small_[t].find(cm.first);
                if (it == small_[t].end()) continue;
                printf("%s[%llu,%llu,%llu,%llu,%llu]", first ? "" : ",", pairs_[t].first, pairs_[t].second, cm.first, it->second, cm.second);
                first = false;
            }
        }
        printf("]}");
    }
    printf("]}\n");
    return 0;
}

// ---------------------------------------------------------------- swapscan
// First value strictly below x for T(x)=x/2 or (3x+sign)/2. Returns false if none within the cap.
static bool firstdrop(u64 x, int sign, u64& land, int& k, int& s) {
    i128 y = x; k = s = 0;
    while (k < 100000) {
        if (y & 1) { y = (3 * y + sign) / 2; s++; } else y /= 2;
        k++;
        if (y < (i128)x) { land = (u64)y; return true; }
    }
    return false;
}
static int mode_swapscan(int argc, char** argv) {
    if (argc < 6) return 1;
    int sign = atoi(argv[2]); u64 amax = strtoull(argv[3], 0, 10), p = strtoull(argv[4], 0, 10), q = strtoull(argv[5], 0, 10);
    u64 nodrop = 0; bool first = true;
    printf("{\"sign\":%d,\"amax\":%llu,\"p\":%llu,\"q\":%llu,\"hits\":[", sign, amax, p, q);
    for (u64 a = 1; a <= amax; a += 2) {
        u64 l1, l2; int k1, s1, k2, s2;
        bool d1 = firstdrop(p * a, sign, l1, k1, s1), d2 = firstdrop(q * a, sign, l2, k2, s2);
        if (!d1 || !d2) { nodrop++; continue; }
        if (l1 % p == 0 && l2 % q == 0 && l1 / p == l2 / q) {
            printf("%s[%llu,%llu,%d,%d,%d,%d]", first ? "" : ",", a, l1 / p, k1, s1, k2, s2);
            first = false;
        }
    }
    printf("],\"no_drop\":%llu}\n", nodrop);
    return 0;
}

int main(int argc, char** argv) {
    if (argc < 2) { fprintf(stderr, "modes: cycles | debut | templates | swapscan\n"); return 1; }
    string m = argv[1];
    if (m == "cycles") return mode_cycles(argc, argv);
    if (m == "debut") return mode_debut(argc, argv);
    if (m == "templates") return mode_templates(argc, argv);
    if (m == "swapscan") return mode_swapscan(argc, argv);
    return 1;
}
