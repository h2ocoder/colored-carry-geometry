// Null model for prime-index returns under index translation.  17 December 2026.
// Companion to research/Index-translation-null.md.  C++17, standard library only.
//
//   T_c(x) = x/2 (x even), (3x+c)/2 (x odd), c = +1 or -1.
//   F_c(x) = first value strictly below x on the T_c orbit of x (0 if none).
//   L_c(x,n) = first value <= n on the orbit of x > n.  L_c(x,n) = n exactly when
//   n is one of the strict records F_c(x), F_c(F_c(x)), ...  (note, section 1).
//
// Modes (each prints one JSON object on stdout, progress on stderr):
//   hubs   [LOG2X=28] [NH=10000]   hub weights from the first-drop tree, ratio profile
//   window [LIM=1000000000] [NMAX=50000000]
//                                  level-1 returns for the translated lookups P(n+d),
//                                  |d| <= 12, the coprime-to-6 window control, the
//                                  double-return sum, signatures and band indices
//   level2 [N2=3000000]            level-2 returns with translated lookups and controls
//   spot   [n=23] [SAMPLES=20000000] [B ...]
//                                  hub weight at n from pseudo-random starts in the
//                                  octaves [2^B, 2^(B+1)), default B = 27 40 56 (a check)
//
// Build:  g++ -O2 -std=c++17 -o index_translation_null index_translation_null.cpp
// All arithmetic on orbits is exact integer arithmetic.  Nothing is sampled except in
// mode spot, which exists to check one number by a different method.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <map>
#include <string>
#include <vector>
using namespace std;
typedef unsigned long long u64;
typedef long long i64;

static const int D = 12;            // translated lookups P(n+d), |d| <= D
static const int CAPF = 20000;      // step cap when computing a first drop
static const int CAPL = 200000;     // step cap for forward first passages

static vector<uint64_t> compbits;   // bit i set: the odd number 2i+1 is not prime
static vector<uint32_t> pr;         // pr[j-1] = P(j)
static inline bool is_prime_odd(u64 x) { u64 i = x >> 1; return !((compbits[i >> 6] >> (i & 63)) & 1ULL); }
static inline bool is_prime(u64 x) { if (x < 2) return false; if (x == 2) return true; if (!(x & 1)) return false; return is_prime_odd(x); }
static inline u64 P(u64 j) { return pr[j - 1]; }

static void sieve(u64 LIM) {
    u64 half = LIM / 2 + 1;
    compbits.assign(half / 64 + 1, 0);
    compbits[0] |= 1ULL;
    for (u64 i = 1; (2 * i + 1) * (2 * i + 1) <= LIM; i++)
        if (!((compbits[i >> 6] >> (i & 63)) & 1ULL)) {
            u64 p = 2 * i + 1;
            for (u64 j = (p * p) >> 1; j < half; j += p) compbits[j >> 6] |= 1ULL << (j & 63);
        }
    pr.clear();
    pr.push_back(2);
    for (u64 i = 1; 2 * i + 1 <= LIM; i++)
        if (!((compbits[i >> 6] >> (i & 63)) & 1ULL)) pr.push_back((uint32_t)(2 * i + 1));
}

static inline u64 Tc(u64 x, int c) { return (x & 1) ? (3 * x + c) >> 1 : x >> 1; }

// ---- first-drop table for odd arguments ------------------------------------------
static vector<uint32_t> Fodd;       // Fodd[i] = F_c(2i+1), 0 when undefined
static vector<u64> Fundef;
static void buildF(u64 LIM, int c) {
    u64 half = LIM / 2 + 1;
    Fodd.assign(half, 0);
    Fundef.clear();
    for (u64 i = 0; i < half; i++) {
        u64 x0 = 2 * i + 1;
        if (x0 > LIM) break;
        u64 x = x0; int t = 0;
        do { x = Tc(x, c); t++; } while (x >= x0 && t < CAPF);
        if (x < x0) Fodd[i] = (uint32_t)x; else Fundef.push_back(x0);
    }
}
static inline u64 Fc(u64 y) { return (y & 1) ? Fodd[y >> 1] : y >> 1; }

// first value <= n from x, by forward iteration; also counts steps k and odd inputs s
static inline u64 firstLE(u64 x, u64 n, int c, int* k = nullptr, int* s = nullptr) {
    int t = 0, o = 0;
    while (x > n && t < CAPL) { o += (int)(x & 1); x = Tc(x, c); t++; }
    if (k) *k = t;
    if (s) *s = o;
    return t < CAPL ? x : 0;
}

static inline u64 cnt6(u64 t) { // number of 1 <= x <= t coprime to 6
    u64 r = t % 6; return 2 * (t / 6) + (r >= 5 ? 2 : (r >= 1 ? 1 : 0));
}

// ---- signatures (k,s): backward words from n: first move doubling, then doubling
// or the inverse odd step, every ratio 2^a/3^b above 1.  cnt = all words, cntO = words
// whose last backward move is the inverse odd step (so the start is odd).
struct Sig { int k, s; double lnR, R, cnt, cntO; long bandP = 0, bandM = 0; u64 minP = 0, maxP = 0, minM = 0, maxM = 0; long retP = 0, retM = 0; };
static vector<Sig> make_sigs(int KMAX, int SMAX, double Rmax) {
    vector<vector<double>> tot(KMAX + 2, vector<double>(SMAX + 2, 0.0)), lastO(KMAX + 2, vector<double>(SMAX + 2, 0.0));
    tot[1][0] = 1.0;
    const double l2 = log(2.0), l3 = log(3.0);
    for (int k = 1; k < KMAX; k++)
        for (int s = 0; s <= SMAX && s <= k; s++) {
            double v = tot[k][s]; if (v == 0) continue;
            tot[k + 1][s] += v;
            if (s + 1 <= SMAX && (k + 1) * l2 - (s + 1) * l3 > 0) { tot[k + 1][s + 1] += v; lastO[k + 1][s + 1] += v; }
        }
    vector<Sig> out;
    for (int k = 1; k <= KMAX; k++)
        for (int s = 0; s <= SMAX; s++) {
            if (tot[k][s] == 0) continue;
            double lnR = k * l2 - s * l3;
            if (lnR > log(Rmax)) continue;
            Sig g; g.k = k; g.s = s; g.lnR = lnR; g.R = exp(lnR); g.cnt = tot[k][s]; g.cntO = lastO[k][s];
            out.push_back(g);
        }
    sort(out.begin(), out.end(), [](const Sig& a, const Sig& b) { return a.lnR < b.lnR; });
    return out;
}
// band indices: 0 < -c (ln(start/n) - ln R) < s/(3n)
static void band_scan(vector<Sig>& sg, u64 n, double start, int smax) {
    double lf = log(start / (double)n), w = (double)smax / (3.0 * (double)n);
    size_t lo = lower_bound(sg.begin(), sg.end(), lf - w, [](const Sig& a, double v) { return a.lnR < v; }) - sg.begin();
    for (size_t i = lo; i < sg.size() && sg[i].lnR <= lf + w; i++) {
        double diff = sg[i].lnR - lf, bw = (double)sg[i].s / (3.0 * (double)n);
        if (sg[i].s == 0) continue;
        if (diff > 0 && diff < bw) { if (!sg[i].bandP++) sg[i].minP = n; sg[i].maxP = n; }
        if (diff < 0 && -diff < bw) { if (!sg[i].bandM++) sg[i].minM = n; sg[i].maxM = n; }
    }
}
static void print_sigs(const vector<Sig>& sg, double wmin) {
    printf("[");
    bool first = true;
    for (const Sig& g : sg) {
        double w = g.cntO / pow(3.0, g.s);
        if (!(g.retP || g.retM || ((g.bandP || g.bandM) && w >= wmin))) continue;
        printf("%s\n    {\"k\":%d,\"s\":%d,\"R\":%.9g,\"words\":%.0f,\"odd_start_words\":%.0f,\"weight\":%.6g,"
               "\"band_plus\":[%ld,%llu,%llu],\"band_minus\":[%ld,%llu,%llu],\"returns_plus\":%ld,\"returns_minus\":%ld}",
               first ? "" : ",", g.k, g.s, g.R, g.cnt, g.cntO, w, g.bandP, g.minP, g.maxP, g.bandM, g.minM, g.maxM, g.retP, g.retM);
        first = false;
    }
    printf("]");
}

// =================================== hubs ==========================================
static int mode_hubs(int LOG2X, int NH) {
    const u64 X2 = 1ULL << LOG2X;
    const int NOCT = 4;                       // octaves (X2/16, X2/8], ..., (X2/2, X2]
    printf("{\"mode\":\"hubs\",\"X2\":%llu,\"NH\":%d,\"octaves\":%d", X2, NH, NOCT);
    vector<vector<double>> est(2, vector<double>(NH + 1, 0.0)), spread(2, vector<double>(NH + 1, 0.0));
    for (int ci = 0; ci < 2; ci++) {
        int c = ci == 0 ? 1 : -1;
        buildF(X2, c);
        fprintf(stderr, "hubs: F table c=%+d built, undefined:", c);
        for (u64 v : Fundef) fprintf(stderr, " %llu", v);
        fprintf(stderr, "\n");
        vector<double> acc(X2 + 1);
        vector<double> mn(NH + 1, 1e300), mx(NH + 1, -1e300), sum(NH + 1, 0.0);
        for (int o = 0; o < NOCT; o++) {
            u64 hi = X2 >> o, lo = hi >> 1;
            fill(acc.begin(), acc.begin() + hi + 1, 0.0);
            for (u64 x = lo + 1; x <= hi; x++) acc[x] = 1.0 / (double)x;
            for (u64 x = hi; x >= 2; x--) { double a = acc[x]; if (a != 0.0) { u64 f = Fc(x); if (f) acc[f] += a; } }
            for (int n = 2; n <= NH; n++) { double e = acc[n] / log(2.0); sum[n] += e; mn[n] = min(mn[n], e); mx[n] = max(mx[n], e); }
        }
        for (int n = 2; n <= NH; n++) { est[ci][n] = sum[n] / NOCT; spread[ci][n] = mx[n] - mn[n]; }
        // ratio profile: mean over m in [1000,10000] of m * (density of starts x with record m) by ratio x/m
        // cells [2^(i/2), 2^((i+1)/2)), all starts and starts coprime to 6
        const u64 XP = 1ULL << 24; const int M1 = 1000, M2 = 10000; const int NC = 20; // ratios 2^1 .. 2^10 ... up to 2^(NC/2)
        vector<double> hitsAll(NC, 0), hits6(NC, 0);
        for (u64 x = M1 + 1; x <= XP; x++) {
            bool c6 = (x & 1) && (x % 3 != 0);
            u64 y = Fc(x);
            while (y > (u64)M2) y = Fc(y);
            while (y >= (u64)M1) {
                double cell = 2.0 * log2((double)x / (double)y);
                int i = (int)floor(cell);
                if (i >= 0 && i < NC) { hitsAll[i] += 1; if (c6) hits6[i] += 1; }
                y = Fc(y);
            }
        }
        printf(",\n\"profile%s\":[", c == 1 ? "_plus" : "_minus");
        for (int i = 0; i < NC; i++) {
            double y1 = pow(2.0, i / 2.0), y2 = pow(2.0, (i + 1) / 2.0);
            double Mcount = M2 - M1 + 1;
            printf("%s{\"ratio_lo\":%.5g,\"ratio_hi\":%.5g,\"all\":%.5f,\"coprime6\":%.5f}", i ? "," : "",
                   y1, y2, hitsAll[i] / (Mcount * (y2 - y1)), 3.0 * hits6[i] / (Mcount * (y2 - y1)));
        }
        printf("]");
        printf(",\n\"F_undefined%s\":[", c == 1 ? "_plus" : "_minus");
        for (size_t i = 0; i < Fundef.size(); i++) printf("%s%llu", i ? "," : "", Fundef[i]);
        printf("]");
    }
    // class means of n*h(n)
    auto class_means = [&](int ci, int mod, int nlo) {
        vector<double> s(mod, 0.0); vector<int> k(mod, 0);
        for (int n = nlo; n <= NH; n++) { s[n % mod] += n * est[ci][n]; k[n % mod]++; }
        printf("[");
        for (int r = 0; r < mod; r++) printf("%s%.4f", r ? "," : "", k[r] ? s[r] / k[r] : 0.0);
        printf("]");
    };
    for (int ci = 0; ci < 2; ci++) {
        const char* tag = ci == 0 ? "plus" : "minus";
        double tot = 0, tot2 = 0, maxspread = 0, relsp = 0; int cntrel = 0;
        for (int n = 2; n <= NH; n++) { tot += n * est[ci][n]; if (n >= 100) tot2 += n * est[ci][n]; }
        for (int n = 100; n <= NH; n++) if (n % 3) { relsp += spread[ci][n] / est[ci][n]; cntrel++; maxspread = max(maxspread, spread[ci][n] / est[ci][n]); }
        printf(",\n\"mean_nh_%s\":{\"n_2_to_NH\":%.5f,\"n_100_to_NH\":%.5f,\"mean_relative_octave_spread\":%.5f,\"max_relative_octave_spread\":%.5f}",
               tag, tot / (NH - 1), tot2 / (NH - 99), relsp / cntrel, maxspread);
        for (int mod : {2, 3, 4, 8, 9, 27}) { printf(",\n\"class_mean_nh_%s_mod%d\":", tag, mod); class_means(ci, mod, 100); }
        printf(",\n\"sum_h_%s\":{", tag);
        bool first = true;
        for (int N : {10, 100, 1000, 10000}) if (N <= NH) { double s = 0; for (int n = 2; n <= N; n++) s += est[ci][n]; printf("%s\"%d\":%.4f", first ? "" : ",", N, s); first = false; }
        printf("}");
        printf(",\n\"h_%s_small\":[", tag);
        for (int n = 2; n <= 64 && n <= NH; n++) printf("%s[%d,%.6f,%.6f]", n > 2 ? "," : "", n, est[ci][n], spread[ci][n]);
        printf("]");
        vector<int> idx; for (int n = 2; n <= NH; n++) idx.push_back(n);
        sort(idx.begin(), idx.end(), [&](int a, int b) { return a * est[ci][a] > b * est[ci][b]; });
        printf(",\n\"top_hubs_%s\":[", tag);
        for (int i = 0; i < 25; i++) printf("%s[%d,%.6f,%.3f]", i ? "," : "", idx[i], est[ci][idx[i]], idx[i] * est[ci][idx[i]]);
        printf("]");
        printf(",\n\"h_%s_23\":[%.6f,%.6f]", tag, est[ci][23], spread[ci][23]);
    }
    printf("}\n");
    return 0;
}

// ================================== window =========================================
struct Hit { uint32_t n; int8_t d; };
static int mode_window(u64 LIM, u64 NMAX) {
    sieve(LIM);
    u64 NP = pr.size();
    fprintf(stderr, "window: %llu primes up to %llu\n", NP, LIM);
    if (NMAX + D > NP) { fprintf(stderr, "NMAX too large\n"); return 1; }
    vector<u64> cps;
    for (u64 v : {10000ULL, 1300000ULL, 7000000ULL, 20000000ULL, 50000000ULL}) if (v <= NMAX) cps.push_back(v);
    if (cps.empty() || cps.back() != NMAX) cps.push_back(NMAX);
    vector<vector<uint16_t>> numer(2, vector<uint16_t>(NMAX + 2, 0));
    vector<vector<uint8_t>> phits(2, vector<uint8_t>(NMAX + 2, 0));
    vector<vector<Hit>> hits(2);
    vector<vector<u64>> und(2);
    double clsHit[2][6] = {{0}}, clsDen[2][6] = {{0}};
    const u64 LIM2 = min<u64>(LIM, 30000000ULL);
    for (int ci = 0; ci < 2; ci++) {
        int c = ci == 0 ? 1 : -1;
        buildF(LIM, c);
        und[ci] = Fundef;
        fprintf(stderr, "window: F table c=%+d built (%zu undefined)\n", c, Fundef.size());
        u64 pi = 2; // primes <= 3
        // x runs over odd numbers from 5; pi = number of primes <= x
        for (u64 x = 5; x <= LIM; x += 2) {
            bool ip = is_prime_odd(x);
            if (ip) pi++;
            if (x % 3 == 0) continue;
            i64 upper = (i64)pi + D, lower = (i64)(ip ? pi - 1 : pi) - (D - 1);
            if (lower < 2) lower = 2;
            u64 y = Fodd[x >> 1];
            while ((i64)y > upper) y = Fc(y);
            while ((i64)y >= lower) {
                if (y <= NMAX) {
                    numer[ci][y]++;
                    if (ip) { phits[ci][y]++; Hit h; h.n = (uint32_t)y; h.d = (int8_t)((i64)pi - (i64)y); hits[ci].push_back(h); }
                }
                y = Fc(y);
            }
        }
        // return rate by residue class of the start modulo 6 (all starts up to LIM2)
        {
            u64 pi2 = 0;
            for (u64 x = 2; x <= LIM2; x++) {
                bool ip = is_prime(x);
                if (ip) pi2++;
                i64 upper = (i64)pi2 + D, lower = (i64)(ip ? pi2 - 1 : pi2) - (D - 1);
                if (lower < 20) lower = 20;
                if (upper < lower) continue;
                int cl = (int)(x % 6);
                clsDen[ci][cl] += (double)(upper - lower + 1);
                u64 y = Fc(x);
                while ((i64)y > upper) y = Fc(y);
                while ((i64)y >= lower) { clsHit[ci][cl] += 1; y = Fc(y); }
            }
        }
        fprintf(stderr, "window: pass c=%+d done, %zu prime hits\n", c, hits[ci].size());
    }
    vector<uint32_t>().swap(Fodd);
    // denominators: starts coprime to 6 with x > m and P(max(1,m-12)) <= x <= P(m+12)
    auto den = [&](u64 m) -> u64 {
        u64 lo = max<u64>(max<u64>(5, m + 1), P(m > (u64)D ? m - D : 1));
        u64 hi = P(m + D);
        return hi >= lo ? cnt6(hi) - cnt6(lo - 1) : 0;
    };
    auto nprimes = [&](u64 m) -> u64 { // prime starts in the same window (those > m and >= 5)
        u64 jlo = m > (u64)D ? m - D : 1; u64 cntp = 0;
        for (u64 j = jlo; j <= m + D; j++) if (P(j) > m && P(j) >= 5) cntp++;
        return cntp;
    };
    printf("{\"mode\":\"window\",\"LIM\":%llu,\"NMAX\":%llu,\"D\":%d,\"class_rate_cutoff\":%llu", LIM, NMAX, D, LIM2);
    vector<Sig> sg = make_sigs(120, 70, 21.0);
    // signatures of the d = 0 returns and regression against forward iteration
    for (int ci = 0; ci < 2; ci++) {
        int c = ci == 0 ? 1 : -1;
        const char* tag = ci == 0 ? "plus" : "minus";
        sort(hits[ci].begin(), hits[ci].end(), [](const Hit& a, const Hit& b) { return a.n != b.n ? a.n < b.n : a.d < b.d; });
        // forward regression for d = 0, all n in [2, NMAX]
        vector<u64> fwd; u64 capped = 0;
        for (u64 n = 2; n <= NMAX; n++) { u64 v = firstLE(P(n), n, c); if (v == 0) capped++; else if (v == n) fwd.push_back(n); }
        // the table pass only uses starts coprime to 6, so it omits n = 2 (start 3)
        vector<u64> tab, fwd3; for (const Hit& h : hits[ci]) if (h.d == 0) tab.push_back(h.n);
        for (u64 n : fwd) if (n >= 3) fwd3.push_back(n);
        bool same = (fwd3 == tab);
        printf(",\n\"%s\":{\"F_undefined\":[", tag);
        for (size_t i = 0; i < und[ci].size(); i++) printf("%s%llu", i ? "," : "", und[ci][i]);
        printf("],\"forward_capped\":%llu,\"forward_matches_table\":%s,\n \"returns_d0\":[", capped, same ? "true" : "false");
        for (size_t i = 0; i < fwd.size(); i++) printf("%s%llu", i ? "," : "", fwd[i]);
        printf("],\n \"returns_d0_prime\":[");
        { bool f = true; for (u64 n : fwd) if (is_prime(n)) { printf("%s%llu", f ? "" : ",", n); f = false; } }
        printf("],\n \"hits\":[");   // [n, d, k, s] for every translated lookup, n >= 2
        bool allband = true;
        for (size_t i = 0; i < hits[ci].size(); i++) {
            const Hit& h = hits[ci][i]; int k, s; u64 start = P((u64)((i64)h.n + h.d));
            u64 v = firstLE(start, h.n, c, &k, &s);
            if (v != h.n) { fprintf(stderr, "MISMATCH at n=%u d=%d\n", h.n, (int)h.d); return 2; }
            double diff = k * log(2.0) - s * log(3.0) - log((double)start / (double)h.n);
            if (!(c * diff > 0 && c * diff < (double)s / (3.0 * h.n))) allband = false;
            if (h.d == 0) for (Sig& g : sg) if (g.k == k && g.s == s) { if (c == 1) g.retP++; else g.retM++; }
            printf("%s[%u,%d,%d,%d]", i ? "," : "", h.n, (int)h.d, k, s);
        }
        printf("],\n \"all_hits_satisfy_band_inequality\":%s,\n \"class_rate_mod6\":[", allband ? "true" : "false");
        for (int r = 0; r < 6; r++) printf("%s[%d,%.0f,%.0f,%.6g]", r ? "," : "", r, clsHit[ci][r], clsDen[ci][r], clsDen[ci][r] > 0 ? clsHit[ci][r] / clsDen[ci][r] : 0.0);
        printf("],\n \"checkpoints\":[");
        for (size_t q = 0; q < cps.size(); q++) {
            u64 N = cps[q];
            long O[2 * D + 1]; memset(O, 0, sizeof(O)); long Oprime[2 * D + 1]; memset(Oprime, 0, sizeof(Oprime));
            for (const Hit& h : hits[ci]) if (h.n >= 20 && h.n <= N) { O[h.d + D]++; if (is_prime(h.n)) Oprime[h.d + D]++; }
            double sq = 0, vq = 0, sqn = 0, vqn = 0, e25 = 0, sq3 = 0; u64 totnum = 0, totden = 0, totph = 0, totpst = 0;
            for (u64 m = 20; m <= N; m++) {
                u64 dn = den(m); double q1 = dn ? (double)numer[ci][m] / dn : 0.0;
                u64 np = 2 * D + 1; // for m >= 20 all 25 primes P(m-12..m+12) exceed m
                double q2 = dn > np ? (double)(numer[ci][m] - phits[ci][m]) / (double)(dn - np) : 0.0;
                sq += q1; vq += q1 * (1 - q1); sqn += q2; vqn += q2 * (1 - q2); e25 += np * q2;
                totnum += numer[ci][m]; totden += dn; totph += phits[ci][m]; totpst += np;
                if (m % 3 == 0) sq3 += q1;
            }
            printf("%s\n  {\"N\":%llu,\"O\":[", q ? "," : "", N);
            for (int d = 0; d <= 2 * D; d++) printf("%s%ld", d ? "," : "", O[d]);
            printf("],\"O_prime_n\":[");
            for (int d = 0; d <= 2 * D; d++) printf("%s%ld", d ? "," : "", Oprime[d]);
            printf("],\"sum_q\":%.4f,\"var_q\":%.4f,\"sum_q_nonprime\":%.4f,\"var_q_nonprime\":%.4f,"
                   "\"prime_hits\":%llu,\"prime_starts\":%llu,\"expected_prime_hits_from_nonprime_rate\":%.3f,"
                   "\"coprime6_hits\":%llu,\"coprime6_starts\":%llu,\"sum_q_at_multiples_of_3\":%.4f}",
                   sq, vq, sqn, vqn, totph, totpst, e25, totnum, totden, sq3);
        }
        printf("],\n \"q_small\":[");
        for (u64 m = 2; m <= 64; m++) { u64 dn = den(m); printf("%s[%llu,%u,%llu,%u,%llu]", m > 2 ? "," : "", m, (unsigned)numer[ci][m], dn, (unsigned)phits[ci][m], nprimes(m)); }
        printf("]}");
    }
    // double returns
    printf(",\n\"double\":{");
    {
        vector<pair<double, u64>> top;
        double s3 = 0, s20 = 0, s24 = 0, s100 = 0, s3n = 0;
        for (u64 m = 3; m <= NMAX; m++) {
            u64 dn = den(m); if (!dn) continue;
            double qp = (double)numer[0][m] / dn, qm = (double)numer[1][m] / dn, pr2 = qp * qm;
            s3 += pr2; if (m >= 20) s20 += pr2; if (m >= 24) s24 += pr2; if (m >= 100) s100 += pr2;
            u64 np = nprimes(m);
            if (dn > np) s3n += ((double)(numer[0][m] - phits[0][m]) / (dn - np)) * ((double)(numer[1][m] - phits[1][m]) / (dn - np));
            if (pr2 > 0) top.push_back({pr2, m});
        }
        sort(top.begin(), top.end(), [](const pair<double, u64>& a, const pair<double, u64>& b) { return a.first > b.first; });
        printf("\"sum_qplus_qminus_from_3\":%.5f,\"from_20\":%.5f,\"from_24\":%.5f,\"from_100\":%.5f,\"from_3_nonprime_starts\":%.5f,\n \"top_terms\":[", s3, s20, s24, s100, s3n);
        for (size_t i = 0; i < top.size() && i < 20; i++) {
            u64 m = top[i].second; u64 dn = den(m);
            printf("%s[%llu,%.5f,%.5f,%.5f]", i ? "," : "", m, (double)numer[0][m] / dn, (double)numer[1][m] / dn, top[i].first);
        }
        printf("],\n \"observed_doubles_by_d\":[");
        for (int d = -D; d <= D; d++) {
            vector<uint32_t> a, b, both;
            for (const Hit& h : hits[0]) if (h.d == d && h.n >= 3) a.push_back(h.n);
            for (const Hit& h : hits[1]) if (h.d == d && h.n >= 3) b.push_back(h.n);
            set_intersection(a.begin(), a.end(), b.begin(), b.end(), back_inserter(both));
            printf("%s[%d,[", d > -D ? "," : "", d);
            for (size_t i = 0; i < both.size(); i++) printf("%s%u", i ? "," : "", both[i]);
            printf("]]");
        }
        u64 d23 = den(23);
        printf("],\n \"at_23\":{\"coprime6_starts\":%llu,\"returning_plus\":%u,\"returning_minus\":%u,\"prime_starts\":%llu,\"prime_returning_plus\":%u,\"prime_returning_minus\":%u}}",
               d23, (unsigned)numer[0][23], (unsigned)numer[1][23], nprimes(23), (unsigned)phits[0][23], (unsigned)phits[1][23]);
    }
    // band indices for level 1, d = 0
    for (u64 n = 2; n <= NMAX; n++) band_scan(sg, n, (double)P(n), 70);
    printf(",\n\"bands_level1\":"); print_sigs(sg, 0.02);
    // crossing indices: first n with P(n) > R n and last n <= NMAX with P(n) < R n, for a few ratios
    printf(",\n\"crossings_level1\":[");
    {
        vector<const Sig*> sel;                 // sg is sorted by R
        for (const Sig& g : sg) { double w = g.cntO / pow(3.0, g.s); if ((g.retP || g.retM || w >= 0.05) && g.s > 0) sel.push_back(&g); }
        vector<u64> a(sel.size(), 0), b(sel.size(), 0);
        size_t up = 0;                          // first n with P(n) > R n
        for (u64 n = 2; n <= NMAX && up < sel.size(); n++) { double f = (double)P(n) / (double)n; while (up < sel.size() && sel[up]->R < f) a[up++] = n; }
        i64 dn = (i64)sel.size() - 1;           // last n <= NMAX with P(n) < R n
        for (u64 n = NMAX; n >= 2 && dn >= 0; n--) { double f = (double)P(n) / (double)n; while (dn >= 0 && sel[dn]->R > f) b[dn--] = n; }
        for (size_t i = 0; i < sel.size(); i++)
            printf("%s[%d,%d,%.9g,%llu,%llu]", i ? "," : "", sel[i]->k, sel[i]->s, sel[i]->R, a[i], b[i] == NMAX ? 0ULL : b[i]);
    }
    printf("]}\n");
    return 0;
}

// ================================== level 2 ========================================
static int mode_level2(u64 N2) {
    const u64 LIM = 1000000000ULL;
    sieve(LIM);
    u64 NP = pr.size();
    if (P(N2 + D) + D > NP) { fprintf(stderr, "N2 too large\n"); return 1; }
    fprintf(stderr, "level2: %llu primes\n", NP);
    printf("{\"mode\":\"level2\",\"N2\":%llu,\"D\":%d,\"controls_per_n\":%d", N2, D, 2 * D);
    vector<Sig> sg = make_sigs(160, 95, 270.0);
    vector<vector<u64>> lists(2);
    for (int ci = 0; ci < 2; ci++) {
        int c = ci == 0 ? 1 : -1;
        const char* tag = ci == 0 ? "plus" : "minus";
        vector<u64> cps; for (u64 v : {1300000ULL, 3000000ULL}) if (v <= N2) cps.push_back(v);
        if (cps.empty() || cps.back() != N2) cps.push_back(N2);
        size_t nc = cps.size();
        vector<vector<long>> Oout(nc, vector<long>(2 * D + 1, 0)), Oin(nc, vector<long>(2 * D + 1, 0));
        vector<long> ctl(nc, 0), ctlN(nc, 0);
        vector<vector<int>> ks;
        u64 capped = 0;
        for (u64 n = 2; n <= N2; n++) {
            u64 q = P(n);
            for (int d = -D; d <= D; d++) {            // outer translation P(P(n)+d)
                if (n < 20 && d != 0) continue;
                u64 start = P((u64)((i64)q + d)); int k, s; u64 v = firstLE(start, n, c, &k, &s);
                if (v == 0) { capped++; continue; }
                if (v == n) {
                    for (size_t i = 0; i < nc; i++) if (n <= cps[i] && (n >= 20 || d == 0)) { if (n >= 20) Oout[i][d + D]++; }
                    if (d == 0) { lists[ci].push_back(n); ks.push_back({(int)n, k, s}); for (Sig& g : sg) if (g.k == k && g.s == s) { if (c == 1) g.retP++; else g.retM++; } }
                }
            }
            if (n >= 20) {
                for (int e = -D; e <= D; e++) {        // inner translation P(P(n+e))
                    u64 start = P(P((u64)((i64)n + e))); u64 v = firstLE(start, n, c);
                    if (v == n) for (size_t i = 0; i < nc; i++) if (n <= cps[i]) Oin[i][e + D]++;
                }
                u64 base = P(q);
                for (int j = -D; j <= D; j++) {        // same class modulo 6: P(P(n)) + 6j
                    if (j == 0) continue;
                    u64 start = (u64)((i64)base + 6 * j); if (start <= n) continue;
                    u64 v = firstLE(start, n, c);
                    for (size_t i = 0; i < nc; i++) if (n <= cps[i]) { ctlN[i]++; if (v == n) ctl[i]++; }
                }
            }
        }
        printf(",\n\"%s\":{\"capped\":%llu,\"returns_d0\":[", tag, capped);
        for (size_t i = 0; i < lists[ci].size(); i++) printf("%s%llu", i ? "," : "", lists[ci][i]);
        printf("],\"signatures_d0\":[");
        for (size_t i = 0; i < ks.size(); i++) printf("%s[%d,%d,%d]", i ? "," : "", ks[i][0], ks[i][1], ks[i][2]);
        printf("],\n \"checkpoints\":[");
        for (size_t i = 0; i < nc; i++) {
            printf("%s\n  {\"N\":%llu,\"O_outer\":[", i ? "," : "", cps[i]);
            for (int d = 0; d <= 2 * D; d++) printf("%s%ld", d ? "," : "", Oout[i][d]);
            printf("],\"O_inner\":[");
            for (int d = 0; d <= 2 * D; d++) printf("%s%ld", d ? "," : "", Oin[i][d]);
            printf("],\"control_hits\":%ld,\"control_starts\":%ld,\"control_expected_per_lookup\":%.4f}", ctl[i], ctlN[i], ctlN[i] ? (double)ctl[i] / (2 * D) : 0.0);
        }
        printf("]}");
    }
    {
        vector<u64> both;
        set_intersection(lists[0].begin(), lists[0].end(), lists[1].begin(), lists[1].end(), back_inserter(both));
        printf(",\n\"double_d0\":[");
        for (size_t i = 0; i < both.size(); i++) printf("%s%llu", i ? "," : "", both[i]);
        printf("]");
    }
    for (u64 n = 2; n <= N2; n++) band_scan(sg, n, (double)P(P(n)), 95);
    printf(",\n\"bands_level2\":"); print_sigs(sg, 0.05);
    printf("}\n");
    return 0;
}

// =================================== spot ==========================================
// Independent check of a hub weight by forward iteration of pseudo-random starts.
// For each sign and each B in the list (default 27, 40, 56): SAMPLES starts uniform in
// [2^B, 2^(B+1)), iterated with 128-bit arithmetic until the first value <= n.
// Fixed seeds (splitmix64), one stream per sign and B.
static int mode_spot(u64 n, u64 samples, const vector<int>& BS) {
    typedef unsigned __int128 u128;
    printf("{\"mode\":\"spot\",\"n\":%llu,\"samples\":%llu,\"rows\":[", n, samples);
    bool first = true;
    for (int ci = 0; ci < 2; ci++) {
        int c = ci == 0 ? 1 : -1;
        for (size_t bi = 0; bi < BS.size(); bi++) {
            int B = BS[bi];
            u64 state = 0x9E3779B97F4A7C15ULL * (u64)(1 + 100 * ci + B), hit = 0, stuck = 0;
            u64 qhit[4] = {0, 0, 0, 0}, qall[4] = {0, 0, 0, 0};   // by quarter of the octave, in x
            for (u64 t = 0; t < samples; t++) {
                state += 0x9E3779B97F4A7C15ULL;
                u64 z = state; z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ULL; z = (z ^ (z >> 27)) * 0x94D049BB133111EBULL; z ^= z >> 31;
                u128 x = (u128)((1ULL << B) | (z >> (64 - B)));
                int qi = (int)(z >> 62), steps = 0;
                qall[qi]++;
                while (x > n && steps < 100000) { x = (x & 1) ? (3 * x + c) >> 1 : x >> 1; steps++; }
                if (x > n) stuck++; else if (x == n) { hit++; qhit[qi]++; }
            }
            double p = (double)hit / (double)samples;
            printf("%s{\"c\":%d,\"log2_lo\":%d,\"hits\":%llu,\"stuck\":%llu,\"fraction\":%.6f,\"standard_error\":%.6f,\"fraction_by_quarter\":[%.6f,%.6f,%.6f,%.6f]}",
                   first ? "" : ",", c, B, hit, stuck, p, sqrt(p * (1 - p) / (double)samples),
                   (double)qhit[0] / qall[0], (double)qhit[1] / qall[1], (double)qhit[2] / qall[2], (double)qhit[3] / qall[3]);
            first = false;
            fprintf(stderr, "spot: c=%+d B=%d fraction %.6f\n", c, B, p);
        }
    }
    printf("]}\n");
    return 0;
}

int main(int argc, char** argv) {
    string mode = argc > 1 ? argv[1] : "";
    if (mode == "spot") {
        vector<int> BS;
        for (int i = 4; i < argc; i++) { int b = atoi(argv[i]); if (b >= 8 && b <= 62) BS.push_back(b); }
        if (BS.empty()) BS = {27, 40, 56};
        return mode_spot(argc > 2 ? strtoull(argv[2], 0, 10) : 23ULL, argc > 3 ? strtoull(argv[3], 0, 10) : 20000000ULL, BS);
    }
    if (mode == "hubs") return mode_hubs(argc > 2 ? atoi(argv[2]) : 28, argc > 3 ? atoi(argv[3]) : 10000);
    if (mode == "window") return mode_window(argc > 2 ? strtoull(argv[2], 0, 10) : 1000000000ULL, argc > 3 ? strtoull(argv[3], 0, 10) : 50000000ULL);
    if (mode == "level2") return mode_level2(argc > 2 ? strtoull(argv[2], 0, 10) : 3000000ULL);
    fprintf(stderr, "usage: %s hubs [LOG2X] [NH] | window [LIM] [NMAX] | level2 [N2] | spot [n] [SAMPLES] [B ...]\n", argv[0]);
    return 1;
}
