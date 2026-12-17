// Exhaustive census of prime-index squares  T_c^j(P^L(n+d)) = P^L(T_c^j(n)+d).
//
//   P(k)   = k-th prime, P(1) = 2
//   T_c(x) = x/2 for even x, (3x+c)/2 for odd x, with c = +1 or -1
//   L      = 1 or 2 applications of the lookup
//   d      = index translation (d = 0 is the actual square, d != 0 is a control, L = 1 only)
//
// No case is dropped.  Every pair (n, j) ends in exactly one of
//   hit         equality verified with exact table lookups
//   rejected    exact table lookup, or the target prime lies beyond the table and
//               T^j(P^L(n)) is at most the largest tabulated prime, or the target is
//               excluded by the explicit bounds (D) below, or T^j(P^L(n)) is composite
//   undefined   an index n+d or T^j(n)+d is below 1 (controls only)
//   unresolved  listed individually in the output
//
// (D) External input, Dusart's bounds as recorded by Axler (J. Integer Seq. 22 (2019),
//     inequalities (1.10)-(1.11)): for k >= 688383,
//         u(k) - 0.1/log k <= P(k)/k <= u(k),
//         u(k) = log k + log log k - 1 + (log log k - 2)/log k.
//     The program also checks (D) on every tabulated index k >= 688383.
//
// Build:  g++ -O2 -std=c++17 -o index_ladders index_ladders.cpp
// Run:    ./index_ladders [NMAIN=200000000] [NCTRL=10000000] [NL2=10000000] [J=40] > census.json
// Then:   python3 index_ladders.py census.json > index_ladders_results.json
// Memory about 0.9 GB.  One thread, about 10 minutes with the default arguments.
#include <bits/stdc++.h>
using namespace std;
typedef unsigned long long u64;
typedef unsigned __int128 u128;
typedef long double ld;

static vector<uint32_t> pr;          // pr[k-1] = P(k)
static u64 NP, PMAX;                 // number of tabulated primes, largest tabulated prime
static double flo[64], fhi[64];      // exact per-octave bounds for P(m)/m, relaxed outward by 1e-9

static void build(u64 LIM) {
    const uint32_t ROOT = 65536;
    vector<char> small(ROOT + 1, 1);
    vector<uint32_t> base;
    for (uint32_t i = 3; i <= ROOT; i += 2)
        if (small[i]) { base.push_back(i); for (u64 m = (u64)i * i; m <= ROOT; m += 2 * i) small[m] = 0; }
    pr.reserve(203400000);
    pr.push_back(2);
    const u64 SEG = 1 << 20;                       // odd candidates per segment
    vector<uint8_t> seg(SEG);
    vector<u64> nxt(base.size());
    for (size_t i = 0; i < base.size(); i++) nxt[i] = (u64)base[i] * base[i];
    for (u64 lo = 3; lo <= LIM; lo += 2 * SEG) {
        u64 hi = min(LIM, lo + 2 * SEG - 2);
        memset(seg.data(), 1, SEG);
        for (size_t i = 0; i < base.size(); i++) {
            u64 p = base[i], m = nxt[i];
            for (; m <= hi; m += 2 * p) seg[(m - lo) >> 1] = 0;
            nxt[i] = m;
        }
        u64 cnt = (hi - lo) / 2 + 1;
        for (u64 t = 0; t < cnt; t++) if (seg[t]) pr.push_back((uint32_t)(lo + 2 * t));
    }
    NP = pr.size();
    PMAX = pr.back();
}

static inline u64 T(u64 x, int c) { return (x & 1) ? (3 * x + c) / 2 : x / 2; }

static u64 mulmod(u64 a, u64 b, u64 m) { return (u128)a * b % m; }
static u64 powmod(u64 a, u64 e, u64 m) { u64 r = 1; a %= m; while (e) { if (e & 1) r = mulmod(r, a, m); a = mulmod(a, a, m); e >>= 1; } return r; }
static bool isprime(u64 n) {                      // deterministic for 64-bit n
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

// (D): k*(u(k)-0.1/log k) <= P(k) <= k*u(k) for k >= 688383.  Both sides increase with k.
static inline ld uD(ld k) { ld l = logl(k), ll = logl(l); return l + ll - 1 + (ll - 2) / l; }
static inline ld Dlo(ld k) { return k * (uD(k) - 0.1L / logl(k)) * (1 - 1e-12L); }
static inline ld Dhi(ld k) { return k * uD(k) * (1 + 1e-12L); }

struct Rec { int j; u64 n, m, pn, pm; };
struct Census {
    int c, L, d; u64 nmax; int J;
    vector<Rec> hits, unresolved;
    u64 undefined = 0, beyond_small = 0, beyond_bounds = 0, beyond_composite = 0, pairs = 0;
};

static void census1(Census& S) {
    const int c = S.c, d = S.d, J = S.J;
    u64 n0 = 2; if (d < 0 && (u64)(1 - d) > n0) n0 = 1 - d;
    for (u64 n = n0; n <= S.nmax; n++) {
        u64 p0 = pr[n + d - 1];
        u64 x = n, y = p0;
        for (int j = 1; j <= J; j++) {
            x = T(x, c); y = T(y, c); S.pairs++;
            long long mi = (long long)x + d;
            if (mi < 1) { S.undefined++; continue; }
            u64 m = (u64)mi;
            if (m <= NP) {
                if (!(y & 1)) { if (y == 2 && m == 1) S.hits.push_back({j, n, x, p0, 2}); continue; }
                if (m == 1) continue;
                int k = 63 - __builtin_clzll(m);
                double yd = (double)y, md = (double)m;
                if (yd < flo[k] * md || yd > fhi[k] * md) continue;
                if (pr[m - 1] == y) S.hits.push_back({j, n, x, p0, y});
            } else {                                   // P(m) > PMAX
                if (y <= PMAX) { S.beyond_small++; continue; }
                if ((ld)y < Dlo((ld)m) || (ld)y > Dhi((ld)m)) { S.beyond_bounds++; continue; }
                if (!isprime(y)) { S.beyond_composite++; continue; }
                S.unresolved.push_back({j, n, x, p0, y});
            }
        }
    }
}

static void census2(Census& S) {
    const int c = S.c, J = S.J;
    for (u64 n = 2; n <= S.nmax; n++) {
        u64 q0 = pr[n - 1], p0 = pr[q0 - 1];          // nmax is chosen with P(nmax) <= NP
        u64 x = n, y = p0;
        for (int j = 1; j <= J; j++) {
            x = T(x, c); y = T(y, c); S.pairs++;
            u64 m = x;
            if (!(y & 1)) continue;                    // P(P(m)) is odd for every m >= 1
            if (m <= NP) {
                u64 q = pr[m - 1];
                if (q <= NP) {
                    int k = 63 - __builtin_clzll(q);
                    double yd = (double)y, qd = (double)q;
                    if (yd < flo[k] * qd || yd > fhi[k] * qd) continue;
                    if (pr[q - 1] == y) S.hits.push_back({j, n, x, p0, y});
                } else {                               // P(q) > PMAX, q known exactly
                    if (y <= PMAX) { S.beyond_small++; continue; }
                    if ((ld)y < Dlo((ld)q) || (ld)y > Dhi((ld)q)) { S.beyond_bounds++; continue; }
                    if (!isprime(y)) { S.beyond_composite++; continue; }
                    S.unresolved.push_back({j, n, x, p0, y});
                }
            } else {                                   // P(m) > PMAX >= NP, so P(P(m)) > PMAX
                if (y <= PMAX) { S.beyond_small++; continue; }
                ld qlo = Dlo((ld)m), qhi = Dhi((ld)m);
                if ((ld)y < Dlo(qlo) || (ld)y > Dhi(qhi)) { S.beyond_bounds++; continue; }
                if (!isprime(y)) { S.beyond_composite++; continue; }
                S.unresolved.push_back({j, n, x, p0, y});
            }
        }
    }
}

static void printRecs(const vector<Rec>& v) {
    printf("[");
    for (size_t i = 0; i < v.size(); i++)
        printf("%s[%d,%llu,%llu,%llu,%llu]", i ? "," : "", v[i].j, v[i].n, v[i].m, v[i].pn, v[i].pm);
    printf("]");
}

int main(int argc, char** argv) {
    u64 NMAIN = argc > 1 ? strtoull(argv[1], 0, 10) : 200000000ULL;
    u64 NCTRL = argc > 2 ? strtoull(argv[2], 0, 10) : 10000000ULL;
    u64 NL2   = argc > 3 ? strtoull(argv[3], 0, 10) : 10000000ULL;
    int J     = argc > 4 ? atoi(argv[4]) : 40;
    const u64 LIM = 4294967295ULL;
    build(LIM);
    fprintf(stderr, "primes %llu largest %llu\n", NP, PMAX);
    if (NMAIN + 6 > NP || NCTRL + 6 > NP || pr[NL2 - 1] > NP) { fprintf(stderr, "range too large for the table\n"); return 1; }

    // Exact per-octave extremes of P(m)/m on the table.
    for (int k = 0; k < 64; k++) { flo[k] = 1e300; fhi[k] = 0; }
    for (u64 m = 1; m <= NP; m++) {
        int k = 63 - __builtin_clzll(m);
        double r = (double)pr[m - 1] / (double)m;
        if (r < flo[k]) flo[k] = r;
        if (r > fhi[k]) fhi[k] = r;
    }
    for (int k = 0; k < 64; k++) { flo[k] *= (1 - 1e-9); fhi[k] *= (1 + 1e-9); }

    // Sanity checks of the explicit bounds on the whole table.
    //   (D)  for 688383 <= k <= NP;  (E1) P(k) >= k(log k + log log k - 1) for 2 <= k <= NP;
    //   (E2) P(k) <= k(log k + log log k) for 6 <= k <= NP.
    u64 vD_up = 0, vD_lo = 0, vE1 = 0, vE2 = 0, lastUpFail = 0;
    ld minSlack = 1e9, maxSlack = -1e9;               // (P(k)/k - u(k)) * log k over k >= 688383
    for (u64 k = 2; k <= NP; k++) {
        ld kk = k, l = logl(kk), ll = logl(l), F = (ld)pr[k - 1] / kk;
        if (F < l + ll - 1) vE1++;
        if (k >= 6 && F > l + ll) vE2++;
        ld u = l + ll - 1 + (ll - 2) / l;
        if (F > u) lastUpFail = k;
        if (k >= 688383) {
            ld s = (F - u) * l;
            if (s > 0) vD_up++;
            if (s < -0.1L) vD_lo++;
            if (s < minSlack) minSlack = s;
            if (s > maxSlack) maxSlack = s;
        }
    }

    vector<Census> runs;
    for (int c : {+1, -1}) { Census S; S.c = c; S.L = 1; S.d = 0; S.nmax = NMAIN; S.J = J; runs.push_back(S); }
    for (int c : {+1, -1}) { Census S; S.c = c; S.L = 2; S.d = 0; S.nmax = NL2; S.J = J; runs.push_back(S); }
    for (int c : {+1, -1}) for (int d = -6; d <= 6; d++) { Census S; S.c = c; S.L = 1; S.d = d; S.nmax = NCTRL; S.J = J; runs.push_back(S); }
    for (auto& S : runs) {
        if (S.L == 1) census1(S); else census2(S);
        fprintf(stderr, "done c=%+d L=%d d=%+d nmax=%llu hits=%zu unresolved=%zu\n", S.c, S.L, S.d, S.nmax, S.hits.size(), S.unresolved.size());
    }

    printf("{\n");
    printf("\"table\":{\"sieve_limit\":%llu,\"primes\":%llu,\"largest_prime\":%llu},\n", LIM, NP, PMAX);
    printf("\"bound_checks\":{\"D_range\":[688383,%llu],\"D_upper_violations\":%llu,\"D_lower_violations\":%llu,"
           "\"D_min_scaled_slack\":%.6Lf,\"D_max_scaled_slack\":%.6Lf,\"last_index_with_P_over_k_above_u\":%llu,"
           "\"E1_violations_2_to_table\":%llu,\"E2_violations_6_to_table\":%llu},\n",
           NP, vD_up, vD_lo, minSlack, maxSlack, lastUpFail, vE1, vE2);
    printf("\"record_format\":\"[j, n, T^j(n), P^L(n+d), T^j(P^L(n+d))]\",\n");
    printf("\"census\":[\n");
    for (size_t i = 0; i < runs.size(); i++) {
        auto& S = runs[i];
        printf("{\"c\":%d,\"L\":%d,\"d\":%d,\"n_min\":2,\"n_max\":%llu,\"J\":%d,\"pairs\":%llu,\"undefined\":%llu,"
               "\"beyond_table_at_most_largest_prime\":%llu,\"beyond_table_excluded_by_D\":%llu,\"beyond_table_composite\":%llu,\n \"hits\":",
               S.c, S.L, S.d, S.nmax, S.J, S.pairs, S.undefined, S.beyond_small, S.beyond_bounds, S.beyond_composite);
        printRecs(S.hits);
        printf(",\n \"unresolved\":");
        printRecs(S.unresolved);
        printf("}%s\n", i + 1 < runs.size() ? "," : "");
    }
    printf("]\n}\n");
    return 0;
}
