// Census helper for research/Index-derivative-tower.md.
//
//   P(k)   = k-th prime, P(1) = 2;  pi(p) = index of the prime p
//   R(n)   = product of pi(p)^e over p^e || n   (R(1) = R(2) = 1, R(P(k)) = k)
//   T_c(x) = x/2 for even x, (3x+c)/2 for odd x,  c = +1 or -1
//
// Parts (all exact integer arithmetic except the logarithms in part mi):
//   soft   R(T_c^j(P(n+d))) = T_c^j(n) + d   for 2 <= n <= NS, 1 <= j <= J, |d| <= DMAX
//   maps   functional graphs of DT_c(n) = R(T_c(P(n))) and D2T_c(n) = R(R(T_c(P(P(n)))))
//   mi     the predeclared dependence test (specification in index_derivative_tower.py), followed by the
//          diagnostic control that was added after the first full run (permutation inside cells x mod Q)
//   lat    Eisenstein displacements E(3x+c) - E(3x)
//
// Tables: all primes up to PRLIM < 2^32 as a list, a bitmap of the primes in (PRLIM, LIM2],
// and R(u) for every u < LTAB coprime to 6.  R of a larger number is computed by trial division.
// A prime factor above LIM2 has no tabulated index.  Such a value is never dropped: the pair is
// rejected by an exact argument, or by the external bounds (D) below, or listed as unresolved.
//
// (D) External input, Dusart's bounds as recorded by Axler (J. Integer Seq. 22 (2019),
//     inequalities (1.10)-(1.11)), the same input as experiments/index_ladders.cpp: for k >= 688383,
//         u(k) - 0.1/log k <= P(k)/k <= u(k),   u(k) = log k + log log k - 1 + (log log k - 2)/log k.
//
// Build:  g++ -O2 -std=c++17 -o index_derivative_tower index_derivative_tower.cpp
// Run:    ./index_derivative_tower [key=value ...] > raw.json      (defaults = the recorded run)
// The driver index_derivative_tower.py compiles this file into a temporary directory and runs it.
#include <bits/stdc++.h>
using namespace std;
typedef unsigned long long u64;
typedef long long i64;
typedef unsigned __int128 u128;
typedef long double ld;

// ----------------------------------------------------------------------------------------------
// prime tables
// ----------------------------------------------------------------------------------------------
static vector<uint32_t> pr;            // pr[k-1] = P(k) for P(k) <= PRLIM
static u64 NP, PMAX, PRLIM, LIM2;      // number and largest of the listed primes; table limits
static vector<u64> bbits, brank;       // odd numbers in (PRLIM, LIM2]: prime bitmap and prefix counts
static u64 BB0, NPALL;                 // first odd number of the bitmap; pi(LIM2)
static vector<uint32_t> bucket;        // bucket[b] = number of listed primes below b * 65536
static vector<uint32_t> tab;           // tab[u/3] = R(u) for u coprime to 6, u < LTAB
static u64 LTAB;

static void build_primes(u64 prlim, u64 lim2) {
    PRLIM = prlim; LIM2 = max(lim2, prlim);
    u64 root = (u64)sqrtl((ld)LIM2) + 2;
    vector<char> small(root + 1, 1);
    vector<u64> base;
    for (u64 i = 3; i <= root; i += 2)
        if (small[i]) { base.push_back(i); for (u64 m = i * i; m <= root; m += 2 * i) small[m] = 0; }
    pr.reserve((size_t)(1.1 * (double)PRLIM / log((double)PRLIM)) + 1000);
    pr.push_back(2);
    BB0 = PRLIM + 1; if (BB0 % 2 == 0) BB0++;
    if (LIM2 >= BB0) bbits.assign((LIM2 - BB0) / 2 / 64 + 2, 0); else bbits.assign(1, 0);
    const u64 SEG = 1 << 20;                        // odd candidates per segment
    vector<uint8_t> seg(SEG);
    vector<u64> nxt(base.size());
    for (size_t i = 0; i < base.size(); i++) nxt[i] = base[i] * base[i];
    for (u64 lo = 3; lo <= LIM2; lo += 2 * SEG) {
        u64 hi = min(LIM2, lo + 2 * SEG - 2);
        memset(seg.data(), 1, SEG);
        for (size_t i = 0; i < base.size(); i++) {
            u64 p = base[i], m = nxt[i];
            for (; m <= hi; m += 2 * p) seg[(m - lo) >> 1] = 0;
            nxt[i] = m;
        }
        u64 cnt = (hi - lo) / 2 + 1;
        for (u64 t = 0; t < cnt; t++) if (seg[t]) {
            u64 v = lo + 2 * t;
            if (v <= PRLIM) pr.push_back((uint32_t)v);
            else { u64 o = (v - BB0) / 2; bbits[o >> 6] |= 1ULL << (o & 63); }
        }
    }
    NP = pr.size(); PMAX = pr.back();
    brank.assign(bbits.size() / 8 + 2, 0);          // brank[b] = number of primes below the first number of word 8b
    u64 run = NP;
    for (size_t w = 0; w < bbits.size(); w++) { if (w % 8 == 0) brank[w / 8] = run; run += __builtin_popcountll(bbits[w]); }
    for (size_t b = (bbits.size() + 7) / 8; b < brank.size(); b++) brank[b] = run;
    NPALL = run;
    bucket.assign(65538, 0);
    for (u64 b = 0; b <= 65537; b++) {
        u64 v = b << 16;
        bucket[b] = v > PMAX ? (uint32_t)NP : (uint32_t)(lower_bound(pr.begin(), pr.end(), (uint32_t)v) - pr.begin());
    }
}

// Exact index of a listed prime, and membership test, for 2 <= q <= PRLIM.
static inline u64 pi_tab(u64 q) {
    u64 b = q >> 16;
    return (u64)(lower_bound(pr.begin() + bucket[b], pr.begin() + bucket[b + 1], (uint32_t)q) - pr.begin()) + 1;
}
static inline bool in_tab(u64 q) {
    u64 b = q >> 16;
    auto hi = pr.begin() + bucket[b + 1];
    auto it = lower_bound(pr.begin() + bucket[b], hi, (uint32_t)q);
    return it != hi && *it == q;
}
static inline bool big_isprime(u64 q) { u64 o = (q - BB0) / 2; return (q & 1) && ((bbits[o >> 6] >> (o & 63)) & 1); }
static inline u64 big_pi(u64 q) {       // q a prime in (PRLIM, LIM2]
    u64 o = (q - BB0) / 2, w = o >> 6;
    u64 r = brank[w >> 3];
    for (u64 i = w & ~7ULL; i < w; i++) r += __builtin_popcountll(bbits[i]);
    return r + __builtin_popcountll(bbits[w] & ((2ULL << (o & 63)) - 1));
}
static u64 nth_prime(u64 k) {           // P(k) for 1 <= k <= NPALL
    if (k <= NP) return pr[k - 1];
    size_t b = (size_t)(upper_bound(brank.begin(), brank.end(), k - 1) - brank.begin()) - 1;   // brank[b] <= k - 1
    u64 need = k - brank[b];            // the need-th prime from word 8b on
    for (u64 w = 8 * (u64)b;; w++) {
        u64 bits = bbits[w]; u64 c = __builtin_popcountll(bits);
        if (need > c) { need -= c; continue; }
        while (--need) bits &= bits - 1;
        return BB0 + 2 * (w * 64 + __builtin_ctzll(bits));
    }
}

static u64 mulmod(u64 a, u64 b, u64 m) { return (u128)a * b % m; }
static u64 powmod(u64 a, u64 e, u64 m) { u64 r = 1; a %= m; while (e) { if (e & 1) r = mulmod(r, a, m); a = mulmod(a, a, m); e >>= 1; } return r; }
static bool mr(u64 n) {                 // deterministic for 64-bit n
    if (n < 2) return false;
    for (u64 p : {2ULL, 3ULL, 5ULL, 7ULL, 11ULL, 13ULL, 17ULL, 19ULL, 23ULL, 29ULL, 31ULL, 37ULL}) { if (n % p == 0) return n == p; }
    u64 d = n - 1; int s = 0; while (!(d & 1)) { d >>= 1; s++; }
    for (u64 a : {2ULL, 3ULL, 5ULL, 7ULL, 11ULL, 13ULL, 17ULL, 19ULL, 23ULL, 29ULL, 31ULL, 37ULL}) {
        u64 x = powmod(a, d, n); if (x == 1 || x == n - 1) continue;
        bool comp = true;
        for (int r = 1; r < s; r++) { x = mulmod(x, x, n); if (x == n - 1) { comp = false; break; } }
        if (comp) return false;
    }
    return true;
}
static u64 n_mr = 0;
static inline bool isprime_any(u64 r) { // r odd, r >= 3
    if (r <= PRLIM) return in_tab(r);
    if (r <= LIM2) return big_isprime(r);
    n_mr++; return mr(r);
}

// ----------------------------------------------------------------------------------------------
// R
// ----------------------------------------------------------------------------------------------
static void build_tab(u64 L) {
    LTAB = L;
    tab.assign(L / 3 + 1, 0);
    tab[0] = 1;                                     // R(1)
    for (u64 i = 1, step = 4; i * 5 < L; i += step, step = 6 - step) {   // i = 1, 5, 7, 11, 13, ...
        uint32_t Ri = tab[i / 3];
        for (u64 k = 2; k < NP; k++) {              // pr[2] = 5
            u64 p = pr[k], m = p * i;
            if (m >= L) break;
            tab[m / 3] = Ri * (uint32_t)(k + 1);
            if (i % p == 0) break;
        }
    }
}

struct RV { u64 r; u64 big; };          // the value is r if big == 0, and r * pi(big) with big a prime > LIM2 otherwise
static u64 n_slow = 0, n_big = 0;

static RV R_rough_big(u64 u) {          // u coprime to 6, u >= LTAB
    const u64 K1 = 169;                 // pr[168] = 1009
    u64 acc = 1, r = u;
    n_slow++;
    for (u64 k = 2;; k++) {
        if (k == K1 && isprime_any(r)) break;
        u64 p = pr[k];
        if (p * p > r) break;           // r is prime
        if (r % p == 0) {
            do { r /= p; acc *= (k + 1); } while (r % p == 0);
            if (r < LTAB) return {acc * tab[r / 3], 0};
            if (k >= K1 && isprime_any(r)) break;
        }
    }
    if (r <= PRLIM) return {acc * pi_tab(r), 0};
    if (r <= LIM2) return {acc * big_pi(r), 0};
    n_big++;
    return {acc, r};
}
static inline RV Rfull(u64 m) {         // any m >= 1
    m >>= __builtin_ctzll(m);
    u64 acc = 1;
    while (m % 3 == 0) { m /= 3; acc *= 2; }
    if (m < LTAB) return {acc * tab[m / 3], 0};
    RV v = R_rough_big(m); v.r *= acc; return v;
}
static int omega_odd(u64 y) {           // number of odd prime factors of y with multiplicity
    y >>= __builtin_ctzll(y);
    int om = 0;
    for (u64 k = 1; y > 1; k++) {
        u64 p = pr[k];
        if (p * p > y) { om++; break; }
        while (y % p == 0) { y /= p; om++; }
        if (y > 1 && k >= 169 && isprime_any(y)) { om++; break; }
    }
    return om;
}

static inline u64 T(u64 x, int c) { return (x & 1) ? (3 * x + c) / 2 : x / 2; }
static inline bool on_cycle(u64 x, int c) {
    if (c == 1) return x == 1 || x == 2;
    switch (x) { case 1: case 5: case 7: case 10: case 17: case 25: case 37: case 55: case 82: case 41: case 61: case 91: case 136: case 68: case 34: return true; }
    return false;
}

// (D)
static inline ld uD(ld k) { ld l = logl(k), ll = logl(l); return l + ll - 1 + (ll - 2) / l; }
static inline ld Dlo(ld k) { return k * (uD(k) - 0.1L / logl(k)) * (1 - 1e-12L); }
static inline ld Dhi(ld k) { return k * uD(k) * (1 + 1e-12L); }

// ----------------------------------------------------------------------------------------------
// part soft
// ----------------------------------------------------------------------------------------------
struct Hit { int j; u64 n, x, y; int a, b, v2, om; };
struct SoftRun {
    int c, d;
    u64 pairs = 0, undefined = 0, big_nondiv = 0, big_small = 0, big_D = 0;
    u64 cnt[4][2] = {{0, 0}, {0, 0}, {0, 0}, {0, 0}};   // [class][terminal]
    vector<Hit> hits, unresolved;
};
// class: 0 = prime, 1 = 2^a times a prime with a >= 1 (includes 2^a, a >= 2), 2 = odd part composite, 3 = the value 1
static int classify(u64 y, int& v2, int& om) {
    v2 = __builtin_ctzll(y); om = omega_odd(y);
    if (y == 1) return 3;
    if (om == 0) return v2 == 1 ? 0 : 1;            // y = 2^v2
    if (om == 1) return v2 == 0 ? 0 : 1;
    return 2;
}

static void soft_census(int c, u64 N, int J, int DM, vector<SoftRun>& S, u64& slowPairs, u64& bigPairs) {
    const int BL = 8, RING = 32;
    static u64 XO[RING][64]; static uint8_t XA[RING][64];
    u64 Y[BL][64], U[BL][64]; uint8_t YB[BL][64]; RV Rv[BL][64];
    u64 filled = 1;
    for (u64 n0 = 1; n0 <= N + DM; n0 += BL) {
        int cb = (int)min<u64>(BL, N + DM - n0 + 1);
        for (int i = 0; i < cb; i++) {
            u64 y = pr[n0 + i - 1]; int b = 0;
            for (int j = 1; j <= J; j++) {
                if (y & 1) { y = (3 * y + c) / 2; b++; } else y /= 2;
                Y[i][j] = y; YB[i][j] = (uint8_t)b;
                u64 u = y >> __builtin_ctzll(y);
                U[i][j] = u;
                if (u < LTAB) __builtin_prefetch(&tab[u / 3]);
            }
        }
        for (int i = 0; i < cb; i++)
            for (int j = 1; j <= J; j++) {
                u64 u = U[i][j];
                if (u % 3 == 0) Rv[i][j] = Rfull(u);
                else if (u < LTAB) Rv[i][j] = {tab[u / 3], 0};
                else { slowPairs++; Rv[i][j] = R_rough_big(u); if (Rv[i][j].big) bigPairs++; }
            }
        u64 need = min<u64>(N, n0 + cb - 1 + DM);
        while (filled < need) {
            filled++;
            u64 x = filled; int a = 0;
            for (int j = 1; j <= J; j++) {
                if (x & 1) { x = (3 * x + c) / 2; a++; } else x /= 2;
                XO[filled % RING][j] = x; XA[filled % RING][j] = (uint8_t)a;
            }
        }
        for (int i = 0; i < cb; i++) {
            i64 np = (i64)(n0 + i);
            for (int d = -DM; d <= DM; d++) {
                i64 n = np - d;
                if (n < 2 || n > (i64)N) continue;
                SoftRun& R = S[d + DM];
                const u64* xo = XO[n % RING];
                for (int j = 1; j <= J; j++) {
                    R.pairs++;
                    i64 t = (i64)xo[j] + d;
                    if (t < 1) { R.undefined++; continue; }
                    const RV& v = Rv[i][j];
                    if (!v.big) {
                        if (v.r != (u64)t) continue;
                        Hit h; h.j = j; h.n = (u64)n; h.x = xo[j]; h.y = Y[i][j]; h.a = XA[n % RING][j]; h.b = YB[i][j];
                        int cls = classify(h.y, h.v2, h.om);
                        R.cnt[cls][on_cycle(h.x, c) ? 1 : 0]++;
                        if (d == 0) R.hits.push_back(h);
                    } else {
                        // R(y) = v.r * pi(q) with q = v.big a prime above LIM2, so pi(q) > NPALL.
                        if ((u64)t % v.r != 0) { R.big_nondiv++; continue; }
                        u64 k = (u64)t / v.r;
                        if (k <= NPALL) { R.big_small++; continue; }          // P(k) <= LIM2 < q
                        if (k >= 688383 && ((ld)v.big < Dlo((ld)k) || (ld)v.big > Dhi((ld)k))) { R.big_D++; continue; }
                        Hit h; h.j = j; h.n = (u64)n; h.x = xo[j]; h.y = Y[i][j]; h.a = XA[n % RING][j]; h.b = YB[i][j]; h.v2 = 0; h.om = 0;
                        R.unresolved.push_back(h);
                    }
                }
            }
        }
    }
}

// ----------------------------------------------------------------------------------------------
// part maps
// ----------------------------------------------------------------------------------------------
static u64 dt_next(u64 n, int c) {      // R(T_c(P(n))); 0 = not computable from the tables
    if (n == 1) return 1;               // T_c(2) = 1
    if (n > NPALL) return 0;
    RV v = Rfull(3 * nth_prime(n) + c);
    return v.big ? 0 : v.r;
}
static u64 d2_next(u64 n, int c) {      // R(R(T_c(P(P(n)))))
    if (n > NPALL) return 0;
    u64 q1 = nth_prime(n);
    if (q1 > NPALL) return 0;
    RV v = Rfull(3 * nth_prime(q1) + c);
    if (v.big) return 0;
    RV w = Rfull(v.r);
    return w.big ? 0 : w.r;
}

struct MapOut {
    vector<vector<u64>> cycles; vector<u64> basin, maxT, maxTN;
    u64 unresolved = 0, firstUnres = 0, ups = 0, peak = 0, bigNodes = 0, longestPath = 0;
    double sumLog = 0;                  // sum of log(image / n) over 2 <= n <= N with a computable image
};
struct BigNode { u64 next; int32_t cid; uint32_t dist; u64 mark; };

template <class F> static MapOut analyze(u64 N, F nextfn, vector<u64>& nx) {
    MapOut M;
    nx.assign(N + 1, 0);
    for (u64 n = 1; n <= N; n++) { nx[n] = nextfn(n); if (nx[n] > n) M.ups++; if (nx[n] > M.peak) M.peak = nx[n]; if (n >= 2 && nx[n]) M.sumLog += log((double)nx[n] / (double)n); }
    vector<int32_t> cid(N + 1, -1); vector<uint32_t> dist(N + 1, 0); vector<uint32_t> mark(N + 1, 0);
    unordered_map<u64, BigNode> big;
    const size_t CAP = 100000000;
    vector<u64> path;
    for (u64 s = 1; s <= N; s++) {
        if (cid[s] != -1) continue;
        path.clear();
        u64 cur = s; int32_t found = -1; uint32_t fd = 0; bool newcycle = false, unres = false;
        while (true) {
            if (cur == 0 || path.size() > CAP) { unres = true; break; }
            if (cur <= N) {
                if (cid[cur] != -1) { found = cid[cur]; fd = dist[cur]; break; }
                if (mark[cur] == s) { newcycle = true; break; }
                mark[cur] = (uint32_t)s; path.push_back(cur); cur = nx[cur];
            } else {
                auto it = big.find(cur);
                if (it == big.end()) { BigNode b; b.next = nextfn(cur); b.cid = -1; b.dist = 0; b.mark = 0; it = big.emplace(cur, b).first; if (b.next > M.peak) M.peak = b.next; }
                BigNode& b = it->second;
                if (b.cid != -1) { found = b.cid; fd = b.dist; break; }
                if (b.mark == s) { newcycle = true; break; }
                b.mark = s; path.push_back(cur); cur = b.next;
            }
        }
        if (path.size() > M.longestPath) M.longestPath = path.size();
        auto setnode = [&](u64 v, int32_t id, uint32_t dd) { if (v <= N) { cid[v] = id; dist[v] = dd; } else { BigNode& b = big[v]; b.cid = id; b.dist = dd; } };
        if (unres || found == -2) { for (u64 v : path) setnode(v, -2, 0); continue; }
        size_t tail = path.size();
        if (newcycle) {
            size_t pos = path.size();
            while (path[--pos] != cur) {}
            vector<u64> cyc(path.begin() + pos, path.end());
            rotate(cyc.begin(), min_element(cyc.begin(), cyc.end()), cyc.end());
            found = (int32_t)M.cycles.size(); fd = 0;
            M.cycles.push_back(cyc);
            for (u64 v : cyc) setnode(v, found, 0);
            tail = pos;
        }
        for (size_t i = tail; i-- > 0;) setnode(path[i], found, fd + (uint32_t)(tail - i));
    }
    M.basin.assign(M.cycles.size(), 0); M.maxT.assign(M.cycles.size(), 0); M.maxTN.assign(M.cycles.size(), 0);
    for (u64 n = 1; n <= N; n++) {
        if (cid[n] < 0) { M.unresolved++; if (!M.firstUnres) M.firstUnres = n; continue; }
        M.basin[cid[n]]++;
        if (dist[n] > M.maxT[cid[n]] || M.maxTN[cid[n]] == 0) { M.maxT[cid[n]] = dist[n]; M.maxTN[cid[n]] = n; }
    }
    M.bigNodes = big.size();
    return M;
}

static void print_map(const char* name, int c, u64 N, const MapOut& M, const string& extra) {
    printf("{\"map\":\"%s\",\"c\":%d,\"n_max\":%llu,\"starts_not_resolved\":%llu,\"first_start_not_resolved\":%llu,"
           "\"n_with_image_above_n\":%llu,\"largest_value_visited\":%llu,\"nodes_above_n_max_visited\":%llu,\"longest_new_path\":%llu,"
           "\"mean_log_image_over_n\":%.6f%s,\n  \"cycles\":[",
           name, c, N, M.unresolved, M.firstUnres, M.ups, M.peak, M.bigNodes, M.longestPath, M.sumLog / (double)(N - 1), extra.c_str());
    vector<size_t> ord(M.cycles.size());
    iota(ord.begin(), ord.end(), 0);
    sort(ord.begin(), ord.end(), [&](size_t a, size_t b) { return M.cycles[a][0] < M.cycles[b][0]; });
    for (size_t t = 0; t < ord.size(); t++) {
        size_t i = ord[t];
        printf("%s\n   {\"members\":[", t ? "," : "");
        for (size_t k = 0; k < M.cycles[i].size(); k++) printf("%s%llu", k ? "," : "", M.cycles[i][k]);
        printf("],\"basin\":%llu,\"longest_transient\":%llu,\"least_start_with_longest_transient\":%llu}", M.basin[i], M.maxT[i], M.maxTN[i]);
    }
    printf("]}");
}

// ----------------------------------------------------------------------------------------------
// parts mi and lat: small tables of g, h, E
// ----------------------------------------------------------------------------------------------
static vector<uint8_t> gF, hF, g5, h5;          // general integers up to IDX; numbers coprime to 6 up to XTOP
static vector<int32_t> EFa, EFb, E5a, E5b;      // E = a + b*omega
static inline void emul(int32_t a, int32_t b, int32_t c, int32_t d, int32_t& ra, int32_t& rb) { ra = a * c - b * d; rb = a * d + b * c - b * d; }

static void build_small(u64 XTOP) {
    u64 IDX = (u64)(upper_bound(pr.begin(), pr.end(), (uint32_t)XTOP) - pr.begin()) + 2;
    gF.assign(IDX + 1, 0); hF.assign(IDX + 1, 0); EFa.assign(IDX + 1, 0); EFb.assign(IDX + 1, 0);
    vector<uint32_t> lpf(IDX + 1, 0);
    EFa[1] = 1;
    u64 cnt = 0;
    for (u64 i = 2; i <= IDX; i++) {
        if (!lpf[i]) {
            lpf[i] = (uint32_t)i; cnt++;
            gF[i] = 1 + gF[cnt]; hF[i] = 1 + hF[cnt];
            if (cnt == 1) { EFa[i] = 1; EFb[i] = 0; } else { EFa[i] = EFa[cnt]; EFb[i] = EFb[cnt] + 1; }
        }
        for (u64 k = 0; k < NP; k++) {
            u64 p = pr[k], m = p * i;
            if (p > lpf[i] || m > IDX) break;
            lpf[m] = (uint32_t)p; gF[m] = gF[p] + gF[i]; hF[m] = max(hF[p], hF[i]);
            emul(EFa[p], EFb[p], EFa[i], EFb[i], EFa[m], EFb[m]);
        }
    }
    u64 n5 = XTOP / 3 + 1;
    g5.assign(n5, 0); h5.assign(n5, 0); E5a.assign(n5, 0); E5b.assign(n5, 0);
    E5a[0] = 1;
    for (u64 i = 1, step = 4; i <= XTOP; i += step, step = 6 - step) {
        for (u64 k = 2; k < NP; k++) {
            u64 p = pr[k], m = p * i;
            if (m > XTOP) break;
            if (i == 1) { g5[m / 3] = 1 + gF[k + 1]; h5[m / 3] = 1 + hF[k + 1]; E5a[m / 3] = EFa[k + 1]; E5b[m / 3] = EFb[k + 1] + 1; }
            else {
                g5[m / 3] = g5[p / 3] + g5[i / 3]; h5[m / 3] = max(h5[p / 3], h5[i / 3]);
                emul(E5a[p / 3], E5b[p / 3], E5a[i / 3], E5b[i / 3], E5a[m / 3], E5b[m / 3]);
            }
            if (i % p == 0) break;
        }
    }
}

static u64 sm_state;
static inline u64 splitmix() { u64 z = (sm_state += 0x9E3779B97F4A7C15ULL); z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ULL; z = (z ^ (z >> 27)) * 0x94D049BB133111EBULL; return z ^ (z >> 31); }
static inline u64 below(u64 n) { return (u64)(((u128)splitmix() * n) >> 64); }   // integer in [0, n)

// Plug-in mutual information in bits of a contingency table cnt[na][nb].
static double mi_bits(const u64* cnt, int na, int nb, u64 N) {
    vector<u64> ra(na, 0), cb(nb, 0);
    for (int a = 0; a < na; a++) for (int b = 0; b < nb; b++) { ra[a] += cnt[a * nb + b]; cb[b] += cnt[a * nb + b]; }
    double s = 0;
    for (int a = 0; a < na; a++) for (int b = 0; b < nb; b++) {
        u64 v = cnt[a * nb + b];
        if (v) s += (double)v * log2((double)v * (double)N / ((double)ra[a] * (double)cb[b]));
    }
    return s / (double)N;
}

struct Strat { vector<uint8_t> A, B; vector<int8_t> a1raw; vector<uint16_t> xm; int q1 = 0, q2 = 0; u64 n = 0; };
// Moduli of the diagnostic control added after the first full run (see the note, section 9).
static const int POSTHOC_Q[2] = {385, 5005};

// The four statistics: A = (a1, A2, A3) with 27 cells, and each coordinate alone, against B (16 cells), conditioned on the stratum.
static void mi_stats(const vector<Strat>& S, const vector<vector<uint8_t>>& Bs, u64 N, double out[4], double* perStratumFull) {
    out[0] = out[1] = out[2] = out[3] = 0;
    for (size_t s = 0; s < S.size(); s++) {
        if (!S[s].n) { if (perStratumFull) perStratumFull[s] = 0; continue; }
        u64 full[27 * 16]; memset(full, 0, sizeof full);
        const uint8_t* A = S[s].A.data(); const uint8_t* B = Bs[s].data();
        for (u64 i = 0; i < S[s].n; i++) full[A[i] * 16 + B[i]]++;
        u64 m1[3 * 16], m2[3 * 16], m3[3 * 16]; memset(m1, 0, sizeof m1); memset(m2, 0, sizeof m2); memset(m3, 0, sizeof m3);
        for (int a = 0; a < 27; a++) for (int b = 0; b < 16; b++) {
            u64 v = full[a * 16 + b];
            m1[(a / 9) * 16 + b] += v; m2[((a / 3) % 3) * 16 + b] += v; m3[(a % 3) * 16 + b] += v;
        }
        double w = (double)S[s].n / (double)N;
        double f = mi_bits(full, 27, 16, S[s].n);
        if (perStratumFull) perStratumFull[s] = f;
        out[0] += w * f; out[1] += w * mi_bits(m1, 3, 16, S[s].n); out[2] += w * mi_bits(m2, 3, 16, S[s].n); out[3] += w * mi_bits(m3, 3, 16, S[s].n);
    }
}

static void run_mi(int c, u64 X0, u64 X1, int NPERM, u64 seed, bool comma) {
    const int NS = 6;
    vector<Strat> S(NS);
    u64 N = 0;
    for (u64 x = X0 | 1; x < X1; x += 2) {
        if (x % 3 == 0) continue;
        u64 m = 3 * x + c; int v = __builtin_ctzll(m); u64 xp = m >> v;
        int s = min(v, NS) - 1;
        int A1 = (int)g5[xp / 3] - (int)g5[x / 3] - 2;                       // g(3x+c) - g(3x) - v
        int h0 = max<int>(2, h5[x / 3]), h1 = max<int>(1, h5[xp / 3]);      // heights of 3x and of 3x+c
        int A2 = h1 < h0 ? 0 : (h1 == h0 ? 1 : 2);
        u64 r0 = Rfull(tab[x / 3]).r, r1 = Rfull(tab[xp / 3]).r;             // R^2(3x) = R^2(x), R^2(3x+c) = R^2(xp)
        int A3 = r1 < r0 ? 0 : (r1 == r0 ? 1 : 2);
        u64 z = T(xp, c); int B = 0;
        for (int i = 0; i < 4; i++) { B |= (int)(z & 1) << i; z = T(z, c); }
        S[s].a1raw.push_back((int8_t)A1); S[s].A.push_back((uint8_t)(A2 * 3 + A3)); S[s].B.push_back((uint8_t)B);
        S[s].xm.push_back((uint16_t)(x % 5005));
        S[s].n++; N++;
    }
    for (auto& st : S) {
        if (!st.n) continue;
        vector<int8_t> srt(st.a1raw); sort(srt.begin(), srt.end());
        st.q1 = srt[st.n / 3]; st.q2 = srt[2 * st.n / 3];
        for (u64 i = 0; i < st.n; i++) { int a1 = st.a1raw[i] < st.q1 ? 0 : (st.a1raw[i] <= st.q2 ? 1 : 2); st.A[i] = (uint8_t)(a1 * 9 + st.A[i]); }
    }
    vector<vector<uint8_t>> Bs(NS);
    for (int s = 0; s < NS; s++) Bs[s] = S[s].B;
    double obs[4], per[NS];
    mi_stats(S, Bs, N, obs, per);
    double sum[4] = {0, 0, 0, 0}, sq[4] = {0, 0, 0, 0}, mn[4], mx[4]; int ge[4] = {0, 0, 0, 0};
    for (int k = 0; k < 4; k++) { mn[k] = 1e300; mx[k] = -1e300; }
    sm_state = seed;
    for (int t = 0; t < NPERM; t++) {
        for (int s = 0; s < NS; s++) { auto& b = Bs[s]; for (u64 i = b.size(); i > 1; i--) { u64 j = below(i); swap(b[i - 1], b[j]); } }
        double st[4]; mi_stats(S, Bs, N, st, nullptr);
        for (int k = 0; k < 4; k++) { sum[k] += st[k]; sq[k] += st[k] * st[k]; mn[k] = min(mn[k], st[k]); mx[k] = max(mx[k], st[k]); if (st[k] >= obs[k]) ge[k]++; }
    }
    const char* names[4] = {"A=(a1,A2,A3)", "a1 alone", "A2 alone", "A3 alone"};
    printf("%s{\"c\":%d,\"x_range\":[%llu,%llu],\"points\":%llu,\"permutations\":%d,\"seed\":%llu,\n  \"strata\":[", comma ? ",\n" : "", c, X0, X1, N, NPERM, seed);
    for (int s = 0; s < NS; s++) printf("%s{\"v\":\"%s%d\",\"points\":%llu,\"a1_cuts\":[%d,%d],\"mi_bits\":%.9e}", s ? "," : "", s == NS - 1 ? ">=" : "", s + 1, S[s].n, S[s].q1, S[s].q2, per[s]);
    printf("],\n  \"statistics\":[");
    for (int k = 0; k < 4; k++) {
        double mean = sum[k] / NPERM, var = sq[k] / NPERM - mean * mean;
        printf("%s\n   {\"A\":\"%s\",\"observed_bits\":%.9e,\"null_mean\":%.9e,\"null_sd\":%.9e,\"null_min\":%.9e,\"null_max\":%.9e,\"permuted_at_least_observed\":%d}",
               k ? "," : "", names[k], obs[k], mean, sqrt(max(0.0, var)), mn[k], mx[k], ge[k]);
    }
    printf("],\n  \"posthoc_controls\":[");
    // Diagnostic added after the first full run: the same four statistics, with B permuted only among the points of the
    // same stratum that have the same residue of x modulo Q.  The predeclared control above is not affected: it has
    // its own seed and has already been computed.
    for (int qi = 0; qi < 2; qi++) {
        const int Q = POSTHOC_Q[qi];
        vector<vector<uint32_t>> idx(NS), start(NS);
        u64 cells = 0;
        for (int s = 0; s < NS; s++) {
            start[s].assign(Q + 1, 0);
            for (u64 i = 0; i < S[s].n; i++) start[s][S[s].xm[i] % Q + 1]++;
            for (int k = 0; k < Q; k++) { if (start[s][k + 1]) cells++; start[s][k + 1] += start[s][k]; }
            idx[s].resize(S[s].n);
            vector<uint32_t> pos(start[s].begin(), start[s].end() - 1);
            for (u64 i = 0; i < S[s].n; i++) idx[s][pos[S[s].xm[i] % Q]++] = (uint32_t)i;
            Bs[s] = S[s].B;
        }
        for (int k = 0; k < 4; k++) { sum[k] = sq[k] = 0; ge[k] = 0; mn[k] = 1e300; mx[k] = -1e300; }
        sm_state = seed + 250 + qi;
        for (int t = 0; t < NPERM; t++) {
            for (int s = 0; s < NS; s++) {
                auto& b = Bs[s]; const uint32_t* ix = idx[s].data();
                for (int k = 0; k < Q; k++) {
                    u64 lo = start[s][k], sz = start[s][k + 1] - lo;
                    for (u64 i = sz; i > 1; i--) { u64 j = below(i); swap(b[ix[lo + i - 1]], b[ix[lo + j]]); }
                }
            }
            double st[4]; mi_stats(S, Bs, N, st, nullptr);
            for (int k = 0; k < 4; k++) { sum[k] += st[k]; sq[k] += st[k] * st[k]; mn[k] = min(mn[k], st[k]); mx[k] = max(mx[k], st[k]); if (st[k] >= obs[k]) ge[k]++; }
        }
        printf("%s\n   {\"modulus\":%d,\"seed\":%llu,\"nonempty_cells\":%llu,\"statistics\":[", qi ? "," : "", Q, seed + 250 + qi, cells);
        for (int k = 0; k < 4; k++) {
            double mean = sum[k] / NPERM, var = sq[k] / NPERM - mean * mean;
            printf("%s\n    {\"A\":\"%s\",\"null_mean\":%.9e,\"null_sd\":%.9e,\"null_min\":%.9e,\"null_max\":%.9e,\"permuted_at_least_observed\":%d}",
                   k ? "," : "", names[k], mean, sqrt(max(0.0, var)), mn[k], mx[k], ge[k]);
        }
        printf("]}");
    }
    printf("]}");
}

// Eisenstein displacements.  The twelve lattice symmetries are z -> u z and z -> u conj(z), u a unit.
static inline void sym(int k, i64 a, i64 b, i64& ra, i64& rb) {
    if (k >= 6) { i64 na = a - b, nb = -b; a = na; b = nb; }                // conjugate
    for (int t = 0; t < k % 6; t++) { i64 na = a - b, nb = a; a = na; b = nb; } // multiply by 1 + omega = -omega^2
    ra = a; rb = b;
}
static void run_lat(u64 X0, u64 X1, int NPERM, u64 seed) {
    vector<array<i64, 2>> dP, dM;
    for (u64 x = X0 | 1; x < X1; x += 2) {
        if (x % 3 == 0) continue;
        i64 ea = E5a[x / 3], eb = E5b[x / 3];
        i64 ta = ea - eb, tb = ea;                                           // E(3x) = (1 + omega) E(x)
        u64 mp = 3 * x + 1, mm = 3 * x - 1;
        u64 xp = mp >> __builtin_ctzll(mp), xm = mm >> __builtin_ctzll(mm);
        dP.push_back({(i64)E5a[xp / 3] - ta, (i64)E5b[xp / 3] - tb});
        dM.push_back({(i64)E5a[xm / 3] - ta, (i64)E5b[xm / 3] - tb});
    }
    u64 N = dP.size();
    unordered_map<u64, uint32_t> id;                                         // packed value -> dense id
    vector<array<i64, 2>> vals;
    auto pack = [](array<i64, 2> z) { return ((u64)(z[0] + (1LL << 30)) << 32) | (u64)(z[1] + (1LL << 30)); };
    auto getid = [&](array<i64, 2> z) { u64 k = pack(z); auto it = id.find(k); if (it != id.end()) return it->second; uint32_t v = (uint32_t)vals.size(); id.emplace(k, v); vals.push_back(z); return v; };
    vector<uint32_t> iP(N), iM(N);
    for (u64 i = 0; i < N; i++) { iP[i] = getid(dP[i]); iM[i] = getid(dM[i]); }
    size_t K = vals.size();
    vector<i64> cP(K, 0), cM(K, 0), hP0(K, 0), hP1(K, 0), hM0(K, 0), hM1(K, 0);
    for (u64 i = 0; i < N; i++) { cP[iP[i]]++; cM[iM[i]]++; ((i & 1) ? hP1 : hP0)[iP[i]]++; ((i & 1) ? hM1 : hM0)[iM[i]]++; }
    auto l1 = [&](const vector<i64>& a, const vector<i64>& b) { i64 s = 0; for (size_t k = 0; k < K; k++) s += llabs(a[k] - b[k]); return s; };
    i64 obs = l1(cP, cM);
    size_t distP = 0, distM = 0;
    for (size_t k = 0; k < K; k++) { distP += cP[k] > 0; distM += cM[k] > 0; }
    // sums and second moments
    i64 sP[5] = {0, 0, 0, 0, 0}, sM[5] = {0, 0, 0, 0, 0};
    for (u64 i = 0; i < N; i++) {
        sP[0] += dP[i][0]; sP[1] += dP[i][1]; sP[2] += dP[i][0] * dP[i][0]; sP[3] += dP[i][1] * dP[i][1]; sP[4] += dP[i][0] * dP[i][1];
        sM[0] += dM[i][0]; sM[1] += dM[i][1]; sM[2] += dM[i][0] * dM[i][0]; sM[3] += dM[i][1] * dM[i][1]; sM[4] += dM[i][0] * dM[i][1];
    }
    // twelve symmetries applied to the c = -1 sample
    i64 symL1[12];
    for (int g = 0; g < 12; g++) {
        map<array<i64, 2>, i64> diff;
        for (size_t k = 0; k < K; k++) { diff[vals[k]] += cP[k]; i64 ra, rb; sym(g, vals[k][0], vals[k][1], ra, rb); diff[{ra, rb}] -= cM[k]; }
        i64 s = 0; for (auto& kv : diff) s += llabs(kv.second);
        symL1[g] = s;
    }
    // paired label swap: for each x exchange the two displacements with probability 1/2
    sm_state = seed;
    int ge = 0; i64 pmin = LLONG_MAX, pmax = 0; double psum = 0, psq = 0;
    vector<i64> a(K), b(K);
    for (int t = 0; t < NPERM; t++) {
        fill(a.begin(), a.end(), 0); fill(b.begin(), b.end(), 0);
        u64 bits = 0; int left = 0;
        for (u64 i = 0; i < N; i++) {
            if (!left) { bits = splitmix(); left = 64; }
            if (bits & 1) { a[iM[i]]++; b[iP[i]]++; } else { a[iP[i]]++; b[iM[i]]++; }
            bits >>= 1; left--;
        }
        i64 v = l1(a, b);
        if (v >= obs) ge++;
        pmin = min(pmin, v); pmax = max(pmax, v); psum += (double)v; psq += (double)v * (double)v;
    }
    // most frequent values
    auto top = [&](const vector<i64>& cnt) {
        vector<uint32_t> e(K);
        iota(e.begin(), e.end(), 0);
        sort(e.begin(), e.end(), [&](uint32_t p, uint32_t q) { if (cnt[p] != cnt[q]) return cnt[p] > cnt[q]; return vals[p] < vals[q]; });
        string s = "[";
        for (int k = 0; k < 8 && k < (int)K; k++) { char buf[128]; snprintf(buf, sizeof buf, "%s[%lld,%lld,%lld]", k ? "," : "", vals[e[k]][0], vals[e[k]][1], cnt[e[k]]); s += buf; }
        return s + "]";
    };
    array<i64, 2> zero = {0, 0};
    i64 zP = id.count(pack(zero)) ? cP[id[pack(zero)]] : 0, zM = id.count(pack(zero)) ? cM[id[pack(zero)]] : 0;
    double mean = psum / NPERM, var = psq / NPERM - mean * mean;
    printf("{\"x_range\":[%llu,%llu],\"points\":%llu,\"distinct_values\":{\"c=+1\":%zu,\"c=-1\":%zu,\"union\":%zu},\n"
           "  \"zero_displacements\":{\"c=+1\":%lld,\"c=-1\":%lld},\n"
           "  \"sums [a, b, a^2, b^2, ab] of displacement a + b*omega\":{\"c=+1\":[%lld,%lld,%lld,%lld,%lld],\"c=-1\":[%lld,%lld,%lld,%lld,%lld]},\n"
           "  \"most_frequent [a, b, count]\":{\"c=+1\":%s,\"c=-1\":%s},\n"
           "  \"L1_distance_of_count_vectors\":{\"c=+1 against c=-1\":%lld,\"c=+1 odd against even positions\":%lld,\"c=-1 odd against even positions\":%lld},\n"
           "  \"L1_after_symmetry_of_c=-1 [unit power k of 1+omega, k+6 = with conjugation]\":[",
           X0, X1, N, distP, distM, K, zP, zM, sP[0], sP[1], sP[2], sP[3], sP[4], sM[0], sM[1], sM[2], sM[3], sM[4],
           top(cP).c_str(), top(cM).c_str(), obs, l1(hP0, hP1), l1(hM0, hM1));
    for (int g = 0; g < 12; g++) printf("%s%lld", g ? "," : "", symL1[g]);
    printf("],\n  \"paired_swap_control\":{\"permutations\":%d,\"seed\":%llu,\"observed_L1\":%lld,\"null_mean\":%.3f,\"null_sd\":%.3f,\"null_min\":%lld,\"null_max\":%lld,\"permuted_at_least_observed\":%d}}",
           NPERM, seed, obs, mean, sqrt(max(0.0, var)), pmin, pmax, ge);
}

// ----------------------------------------------------------------------------------------------
int main(int argc, char** argv) {
    map<string, u64> P = {{"NS", 10000000ULL}, {"J", 40}, {"DM", 12}, {"NM", 10000000ULL}, {"NM2", 10000000ULL},
                          {"PRLIM", 4294967295ULL}, {"LIM2", 15000000000ULL}, {"LTAB", 900000000ULL},
                          {"XA", 1000000ULL}, {"XB", 13000000ULL}, {"XC", 25000000ULL}, {"NPERM", 200},
                          {"soft", 1}, {"maps", 1}, {"mi", 1}, {"lat", 1}};
    for (int i = 1; i < argc; i++) {
        string a = argv[i]; size_t e = a.find('=');
        if (e == string::npos || !P.count(a.substr(0, e))) { fprintf(stderr, "unknown argument %s\n", argv[i]); return 1; }
        P[a.substr(0, e)] = strtoull(a.c_str() + e + 1, 0, 10);
    }
    const u64 NS = P["NS"], NM = P["NM"], NM2 = P["NM2"]; const int J = (int)P["J"], DM = (int)P["DM"];
    if (J > 62 || DM > 12) { fprintf(stderr, "J or DM too large\n"); return 1; }
    build_primes(P["PRLIM"], P["LIM2"]);
    fprintf(stderr, "primes listed %llu largest %llu, pi(LIM2) = %llu\n", NP, PMAX, NPALL);
    if (P["LTAB"] > PMAX) { fprintf(stderr, "LTAB exceeds the prime list\n"); return 1; }
    build_tab(P["LTAB"]);
    fprintf(stderr, "R table built\n");
    if (NS + DM > NP || NM > NP || NM2 > NP) { fprintf(stderr, "range too large for the table\n"); return 1; }

    // Self-test of the bitmap index: select and rank are inverse on a sample, and P(455052511) = 9999999967.
    u64 selfBad = 0, selfN = 0, p455 = NPALL >= 455052511ULL ? nth_prime(455052511ULL) : 0;
    for (u64 k = NP + 1; k <= NPALL; k += 9973) {
        u64 q = nth_prime(k); selfN++;
        if (q <= PRLIM || q > LIM2 || !big_isprime(q) || big_pi(q) != k) selfBad++;
    }
    if (NPALL > NP) { u64 q = nth_prime(NPALL); selfN++; if (!big_isprime(q) || big_pi(q) != NPALL) selfBad++; }
    printf("{\n\"table\":{\"prime_list_limit\":%llu,\"primes_listed\":%llu,\"largest_listed_prime\":%llu,\"bitmap_limit\":%llu,\"pi_of_bitmap_limit\":%llu,\"R_table_limit\":%llu,"
           "\"bitmap_selftest_samples\":%llu,\"bitmap_selftest_failures\":%llu,\"P(455052511)\":%llu}",
           PRLIM, NP, PMAX, LIM2, NPALL, LTAB, selfN, selfBad, p455);

    if (P["soft"]) {
        printf(",\n\"soft_record_format\":\"[j, n, T^j(n), T^j(P(n)), odd steps from n, odd steps from P(n), v2 of the value, odd prime factors of the value with multiplicity]\",\n\"soft\":[");
        bool first = true;
        for (int c : {+1, -1}) {
            vector<SoftRun> S(2 * DM + 1);
            for (int d = -DM; d <= DM; d++) { S[d + DM].c = c; S[d + DM].d = d; }
            u64 slowPairs = 0, bigPairs = 0;
            soft_census(c, NS, J, DM, S, slowPairs, bigPairs);
            fprintf(stderr, "soft c=%+d done: values beyond R table %llu, with a prime factor above the bitmap %llu\n", c, slowPairs, bigPairs);
            for (auto& R : S) {
                printf("%s\n{\"c\":%d,\"d\":%d,\"n_min\":2,\"n_max\":%llu,\"J\":%d,\"pairs\":%llu,\"undefined\":%llu,"
                       "\"values_beyond_R_table_for_this_sign\":%llu,\"values_with_prime_factor_above_bitmap_for_this_sign\":%llu,"
                       "\"big_rejected_not_divisible\":%llu,\"big_rejected_index_too_small\":%llu,\"big_rejected_by_D\":%llu,"
                       "\"counts [class][nonterminal, terminal]\":[[%llu,%llu],[%llu,%llu],[%llu,%llu],[%llu,%llu]]",
                       first ? "" : ",", R.c, R.d, NS, J, R.pairs, R.undefined, slowPairs, bigPairs, R.big_nondiv, R.big_small, R.big_D,
                       R.cnt[0][0], R.cnt[0][1], R.cnt[1][0], R.cnt[1][1], R.cnt[2][0], R.cnt[2][1], R.cnt[3][0], R.cnt[3][1]);
                first = false;
                printf(",\n \"unresolved\":[");
                for (size_t i = 0; i < R.unresolved.size(); i++) { auto& h = R.unresolved[i]; printf("%s[%d,%llu,%llu,%llu]", i ? "," : "", h.j, h.n, h.x, h.y); }
                printf("]");
                if (R.d == 0) {
                    printf(",\n \"hits\":[");
                    for (size_t i = 0; i < R.hits.size(); i++) { auto& h = R.hits[i]; printf("%s[%d,%llu,%llu,%llu,%d,%d,%d,%d]", i ? "," : "", h.j, h.n, h.x, h.y, h.a, h.b, h.v2, h.om); }
                    printf("]");
                }
                printf("}");
            }
        }
        printf("]");
    }

    if (P["maps"]) {
        printf(",\n\"maps\":[\n");
        bool first = true;
        for (int c : {+1, -1}) {
            vector<u64> nx;
            MapOut M = analyze(NM, [&](u64 n) { return dt_next(n, c); }, nx);
            // where the image exceeds n: is (3P(n)+c)/2 prime?
            u64 primeCase = 0, primeCaseUp = 0, otherUp = 0, otherUpMax = 0, fixedPts = 0;
            string otherList = "[";
            for (u64 n = 2; n <= NM; n++) {
                u64 m = 3 * (u64)pr[n - 1] + c;
                bool pc = (m % 4 == 2) && isprime_any(m / 2);
                if (pc) primeCase++;
                if (nx[n] == n) fixedPts++;
                if (nx[n] > n) { if (pc) primeCaseUp++; else { otherUp++; otherUpMax = n; if (otherUp <= 400) { char buf[32]; snprintf(buf, sizeof buf, "%s%llu", otherUp > 1 ? "," : "", n); otherList += buf; } } }
            }
            otherList += "]";
            char extra[256];
            snprintf(extra, sizeof extra, ",\"n_with_(3P(n)+c)/2_prime\":%llu,\"of_these_image_above_n\":%llu,\"image_above_n_otherwise\":%llu,\"largest_such_n\":%llu,\"fixed_points_n_ge_2\":%llu",
                     primeCase, primeCaseUp, otherUp, otherUpMax, fixedPts);
            printf("%s", first ? "" : ",\n"); first = false;
            print_map("DT", c, NM, M, string(extra) + ",\"image_above_n_otherwise_list\":" + otherList);
            fprintf(stderr, "DT c=%+d done\n", c);
        }
        for (int c : {+1, -1}) {
            vector<u64> nx;
            MapOut M = analyze(NM2, [&](u64 n) { return d2_next(n, c); }, nx);
            u64 direct0 = 0;
            for (u64 n = 1; n <= NM2; n++) if (nx[n] == 0) direct0++;
            char extra[128];
            snprintf(extra, sizeof extra, ",\"n_with_image_not_computable\":%llu", direct0);
            printf(",\n");
            print_map("D2T", c, NM2, M, extra);
            fprintf(stderr, "D2T c=%+d done\n", c);
        }
        printf("]");
    }

    if (P["mi"] || P["lat"]) build_small(3 * P["XC"] + 1);
    if (P["mi"]) {
        printf(",\n\"mi\":[\n");
        bool comma = false;
        for (int rep = 0; rep < 2; rep++)
            for (int c : {+1, -1}) {
                u64 X0 = rep ? P["XB"] : P["XA"], X1 = rep ? P["XC"] : P["XB"];
                u64 seed = 20261217ULL + (c < 0 ? 1000 : 0) + (rep ? 500 : 0);
                run_mi(c, X0, X1, (int)P["NPERM"], seed, comma); comma = true;
                fprintf(stderr, "mi rep=%d c=%+d done\n", rep, c);
            }
        printf("]");
    }
    if (P["lat"]) {
        printf(",\n\"lattice\":");
        run_lat(P["XA"], P["XB"], (int)P["NPERM"], 20261217ULL + 7000);
        fprintf(stderr, "lattice done\n");
    }
    { FILE* f = fopen("/proc/self/status", "r"); char line[256]; while (f && fgets(line, sizeof line, f)) if (!strncmp(line, "VmHWM", 5)) fprintf(stderr, "%s", line); if (f) fclose(f); }
    printf(",\n\"counters\":{\"values_beyond_R_table\":%llu,\"values_with_prime_factor_above_bitmap\":%llu,\"miller_rabin_calls\":%llu}\n}\n", n_slow, n_big, n_mr);
    return 0;
}
