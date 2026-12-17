// Census helper for research/Index-derivative-orbits.md.
//
//   P(k)   = k-th prime, P(1) = 2;  pi(p) = index of the prime p
//   R(n)   = product of pi(p)^e over p^e || n   (R(1) = R(2) = 1, R(P(k)) = k)
//   T_c(x) = x/2 for even x, (3x+c)/2 for odd x;  U_c(x) = odd part of 3x+c for odd x;  c = +1 or -1
//   DT_c(n) = R(T_c(P(n)))  (= R(3P(n)+c) for n >= 2, and DT_c(1) = 1)
//
// The driver index_derivative_orbits.py compiles this file into a temporary directory, runs it and
// reads the JSON it prints and the per-index arrays it writes.  The specification of every test is the
// block PREDECLARED in the driver; this file only implements it.
//
// Exactness.  Primes are tabulated below LIM = 2^LIMLOG (bitmap of odd numbers with a rank directory).
// R(x) is exact when every prime factor of x is below LIM.  A value with a prime factor >= LIM is never
// dropped silently: in the tests that compare R(x) with an index a <= pi(LIM) it is decided exactly
// (R(x) >= pi(q) > pi(LIM) >= a), and wherever the exact value would be needed it is counted and
// reported as unresolved or dropped.
//
// Build:  g++ -O2 -std=c++17 -o index_derivative_orbits index_derivative_orbits.cpp
// Run:    ./index_derivative_orbits OUT=dir [N=10000000 N2=30000000 NCH=100000000 NB=1000000 LIMLOG=33 ...]
#include <bits/stdc++.h>
using namespace std;
typedef unsigned long long u64;
typedef long long i64;
typedef unsigned __int128 u128;
typedef long double ld;

// ----------------------------------------------------------------------------------------------
// prime table
// ----------------------------------------------------------------------------------------------
static u64 LIM;                    // primes are tabulated below LIM
static u64 GLIM;                   // min(LIM, 2^32): the bound used by test E2 and by the size bins
static vector<u64> pb;             // bit i set <=> 2i+1 is prime
static vector<uint32_t> pdir;      // pdir[b] = number of set bits in the words [0, 8b)
static u64 NPR;                    // number of primes below LIM, the prime 2 included
static vector<uint32_t> PA;        // PA[k] = P(k) for 1 <= k <= NPA
static u64 NPA;
static vector<uint32_t> sp;        // odd primes below max(65536, a power of two >= sqrt(LIM)); sp[i] has index i + 2
static vector<u64> spinv, splim;   // inverse modulo 2^64 and floor((2^64-1)/p)

static inline bool tab_isprime(u64 x) { return (x & 1) ? ((pb[x >> 7] >> ((x >> 1) & 63)) & 1) : (x == 2); }
static inline u64 tab_pi(u64 x) {  // number of primes <= x, for 2 <= x < LIM
    u64 i = (x - 1) >> 1, w = i >> 6, b = w >> 3;
    u64 r = pdir[b];
    for (u64 j = b << 3; j < w; j++) r += __builtin_popcountll(pb[j]);
    u64 sh = i & 63;
    r += __builtin_popcountll(sh == 63 ? pb[w] : (pb[w] & ((1ULL << (sh + 1)) - 1)));
    return r + 1;
}
static u64 nth_prime(u64 k) {      // P(k), 1 <= k <= NPR
    if (k <= NPA) return PA[k];
    u64 t = k - 1;                 // the t-th set bit, counted from 1
    u64 lo = 0, hi = pdir.size() - 1;
    while (lo < hi) { u64 mid = (lo + hi + 1) >> 1; if (pdir[mid] < t) lo = mid; else hi = mid - 1; }
    u64 r = pdir[lo];
    for (u64 w = lo << 3;; w++) {
        u64 c = __builtin_popcountll(pb[w]);
        if (r + c >= t) {
            u64 v = pb[w];
            for (;;) { int b = __builtin_ctzll(v); if (++r == t) return 2 * (w * 64 + b) + 1; v &= v - 1; }
        }
        r += c;
    }
}

static void build_primes(int limlog, u64 npa) {
    LIM = 1ULL << limlog;
    GLIM = min(LIM, 1ULL << 32);
    u64 nbits = LIM / 2;
    pb.assign(nbits / 64 + 8, 0);
    {
        u64 SPB = 65536;                             // sp must reach sqrt(LIM), and 65536 in any case
        while (SPB * SPB < LIM) SPB *= 2;
        vector<char> s(SPB, 1);
        for (u64 i = 3; i < SPB; i += 2) if (s[i]) { sp.push_back((uint32_t)i); for (u64 m = i * i; m < SPB; m += 2 * i) s[m] = 0; }
        for (uint32_t p : sp) {
            u64 inv = p; for (int k = 0; k < 6; k++) inv *= 2 - (u64)p * inv;
            spinv.push_back(inv); splim.push_back(~0ULL / p);
        }
    }
    const u64 SEG = 1 << 18;
    vector<uint8_t> seg(SEG + 64);
    vector<u64> nxt(sp.size());
    for (size_t i = 0; i < sp.size(); i++) nxt[i] = ((u64)sp[i] * sp[i] - 1) / 2;
    for (u64 lo = 0; lo < nbits; lo += SEG) {
        u64 hi = min(nbits, lo + SEG), len = hi - lo;
        memset(seg.data(), 1, SEG + 64);
        for (size_t i = 0; i < sp.size(); i++) {
            u64 p = sp[i], m = nxt[i];
            if (m >= hi) { if (p * p / 2 >= hi) break; continue; }
            for (; m < hi; m += p) seg[m - lo] = 0;
            nxt[i] = m;
        }
        for (u64 j = 0; j < len; j += 64) {
            u64 w = 0;
            for (int k = 0; k < 8; k++) {
                u64 v; memcpy(&v, &seg[j + 8 * k], 8);
                w |= ((v * 0x0102040810204080ULL) >> 56) << (8 * k);
            }
            if (j + 64 > len) w &= (len - j == 64) ? ~0ULL : ((1ULL << (len - j)) - 1);
            pb[(lo + j) >> 6] = w;
        }
    }
    pb[0] &= ~1ULL;                                  // 1 is not prime
    size_t nw = pb.size();
    pdir.assign(nw / 8 + 2, 0);
    u64 run = 0;
    for (size_t w = 0; w < nw; w++) { if (w % 8 == 0) pdir[w / 8] = (uint32_t)run; run += __builtin_popcountll(pb[w]); }
    for (size_t b = (nw + 7) / 8; b < pdir.size(); b++) pdir[b] = (uint32_t)run;
    NPR = run + 1;
    NPA = min(npa, NPR);
    PA.assign(NPA + 1, 0);
    PA[1] = 2;
    u64 k = 1;
    for (size_t w = 0; w < nw && k < NPA; w++) {
        u64 v = pb[w];
        while (v && k < NPA) { int b = __builtin_ctzll(v); PA[++k] = (uint32_t)(2 * (w * 64 + b) + 1); v &= v - 1; }
    }
}

// ----------------------------------------------------------------------------------------------
// 64-bit Montgomery arithmetic, Miller-Rabin, Pollard rho
// ----------------------------------------------------------------------------------------------
struct Mont {
    u64 n, ninv, r2, one;
    explicit Mont(u64 n_) : n(n_) {
        ninv = n; for (int k = 0; k < 6; k++) ninv *= 2 - n * ninv;
        one = (~0ULL % n + 1) % n;                   // 2^64 mod n
        r2 = (u64)(((u128)one * one) % n);           // 2^128 mod n
    }
    inline u64 reduce(u128 x) const {
        u64 q = (u64)x * ninv;
        u64 m = (u64)(((u128)q * n) >> 64), h = (u64)(x >> 64);
        return h >= m ? h - m : h - m + n;
    }
    inline u64 mul(u64 a, u64 b) const { return reduce((u128)a * b); }
    inline u64 to(u64 a) const { return mul(a % n, r2); }
};
static bool miller_rabin(u64 n) {                    // n odd, n > 2^20; deterministic below 2^64
    static const u64 bases[7] = {2, 325, 9375, 28178, 450775, 9780504, 1795265022};
    Mont M(n);
    u64 d = n - 1; int s = __builtin_ctzll(d); d >>= s;
    u64 one = M.one, mone = n - one;
    for (u64 a : bases) {
        a %= n; if (a == 0) continue;
        u64 x = one, b = M.to(a), e = d;
        while (e) { if (e & 1) x = M.mul(x, b); b = M.mul(b, b); e >>= 1; }
        if (x == one || x == mone) continue;
        bool comp = true;
        for (int r = 1; r < s && comp; r++) { x = M.mul(x, x); if (x == mone) comp = false; }
        if (comp) return false;
    }
    return true;
}
static inline bool is_prime(u64 x) {                 // any x >= 1
    if (x < LIM) return tab_isprime(x);
    if (!(x & 1)) return false;
    for (int i = 0; i < 12; i++) if (x * spinv[i] <= splim[i]) return false;
    return miller_rabin(x);
}
static u64 rho(u64 n) {                              // n odd, composite, no prime factor below 2048
    u64 rt = (u64)sqrtl((ld)n);
    while (rt * rt > n) rt--;
    while ((rt + 1) * (rt + 1) <= n) rt++;
    if (rt * rt == n) return rt;
    Mont M(n);
    for (u64 c0 = 1;; c0++) {
        u64 c = M.to(c0), y = M.to(2), x = y, q = M.one, g = 1, ys = y;
        auto f = [&](u64 v) { u64 t = M.mul(v, v) + c; return t >= n ? t - n : t; };
        for (u64 r = 1; g == 1; r <<= 1) {
            x = y;
            for (u64 i = 0; i < r; i++) y = f(y);
            for (u64 k = 0; k < r && g == 1; k += 64) {
                ys = y;
                u64 lim = min<u64>(64, r - k);
                for (u64 i = 0; i < lim; i++) { y = f(y); q = M.mul(q, x > y ? x - y : y - x); }
                g = __gcd(q, n);
            }
        }
        if (g == n) { g = 1; while (g == 1) { ys = f(ys); g = __gcd(x > ys ? x - ys : ys - x, n); } }
        if (g != n) return g;
    }
}

// prime factors of an odd x >= 1 with multiplicity, in no particular order; returns their number
static int factor_odd(u64 x, u64 *out) {
    int k = 0;
    if (x == 1) return 0;
    if (x < LIM && tab_isprime(x)) { out[0] = x; return 1; }
    size_t ns = sp.size();
    for (size_t i = 0; i < ns; i++) {
        u64 p = sp[i];
        if (p * p > x) { out[k++] = x; return k; }
        u64 q = x * spinv[i];
        if (q <= splim[i]) {
            do { x = q; out[k++] = p; q = x * spinv[i]; } while (q <= splim[i]);
            if (x == 1) return k;
            if (x < LIM && tab_isprime(x)) { out[k++] = x; return k; }
        }
        if (i == 308 && x >= (1ULL << 32)) break;    // sp[308] = 2039: from here on split by rho
    }
    // x has no prime factor below 2048 (or below 65536 when x < 2^32, in which case x is prime)
    if (x < (1ULL << 32)) { out[k++] = x; return k; }
    u64 st[64]; int ntop = 0; st[ntop++] = x;
    while (ntop) {
        u64 v = st[--ntop];
        if (v < (1ULL << 22) || is_prime(v)) { out[k++] = v; continue; }
        u64 g = rho(v);
        st[ntop++] = g; st[ntop++] = v / g;
    }
    return k;
}
static const u64 BIG = ~0ULL;
static inline bool same(u64 a, u64 b) { return a == b && a != BIG; }
// R(x) for odd x; BIG when x has a prime factor >= LIM
static u64 R_odd(u64 x) {
    u64 f[64]; int k = factor_odd(x, f);
    u64 r = 1;
    for (int i = 0; i < k; i++) {
        u64 q = f[i];
        if (q < 65536) { r *= (u64)(lower_bound(sp.begin(), sp.end(), (uint32_t)q) - sp.begin()) + 2; }
        else if (q < LIM) r *= tab_pi(q);
        else return BIG;
    }
    return r;
}
// g(x) = ln(x / R(x)) = sum of ln(q / pi(q)); also Omega.  false when a prime factor is >= GLIM = min(LIM, 2^32)
static bool g_odd(u64 x, double &g, int &om) {
    u64 f[64]; int k = factor_odd(x, f);
    g = 0; om = k;
    for (int i = 0; i < k; i++) {
        u64 q = f[i], ix;
        if (q < 65536) ix = (u64)(lower_bound(sp.begin(), sp.end(), (uint32_t)q) - sp.begin()) + 2;
        else if (q < GLIM) ix = tab_pi(q);
        else return false;
        g += log((double)q / (double)ix);
    }
    return true;
}

// ----------------------------------------------------------------------------------------------
// exact mean of g over all integers prime to 6 in an interval
//   S(X) = sum of g(x) over x <= X prime to 6 = sum over primes q >= 5 and e >= 1 of h(q) C6(floor(X/q^e)),
//   h(q) = ln(q/pi(q)),  C6(m) = #{k <= m : gcd(k, 6) = 1}
// ----------------------------------------------------------------------------------------------
static vector<double> Hblk;        // Hblk[b] = sum of h(q) over the odd primes q in the words [0, 8b)
static void build_H() {
    size_t nb = pdir.size();
    Hblk.assign(nb, 0);
    double run = 0; u64 idx = 1;
    size_t nw = pb.size();
    for (size_t w = 0; w < nw; w++) {
        if (w % 8 == 0) Hblk[w / 8] = run;
        u64 v = pb[w];
        while (v) { int b = __builtin_ctzll(v); v &= v - 1; idx++; run += log((double)(2 * (w * 64 + b) + 1) / (double)idx); }
    }
    for (size_t b = (nw + 7) / 8; b < nb; b++) Hblk[b] = run;
}
static double Hsum(u64 y) {        // sum of h(q) over primes 5 <= q <= y, for y < LIM
    if (y < 5) return 0;
    u64 i = (y - 1) >> 1, w = i >> 6, b = w >> 3;
    double r = Hblk[b]; u64 idx = (u64)pdir[b] + 1;
    for (u64 j = b << 3; j <= w; j++) {
        u64 v = pb[j];
        if (j == w) { u64 sh = i & 63; if (sh != 63) v &= (1ULL << (sh + 1)) - 1; }
        while (v) { int bb = __builtin_ctzll(v); v &= v - 1; idx++; r += log((double)(2 * (j * 64 + bb) + 1) / (double)idx); }
    }
    return r - log(1.5);
}
static inline u64 C6(u64 m) { return m - m / 2 - m / 3 + m / 6; }
static ld S_exact(u64 X) {         // X < GLIM
    if (X < 5) return 0;
    ld s = 0;
    u64 rt = (u64)sqrtl((ld)X);
    while (rt * rt > X) rt--;
    while ((rt + 1) * (rt + 1) <= X) rt++;
    for (size_t i = 1; i < sp.size() && sp[i] <= rt; i++) {
        u64 q = sp[i]; ld h = logl((ld)q / (ld)(i + 2));
        for (u64 pw = q; pw <= X; pw *= q) s += h * (ld)C6(X / pw);
    }
    double hprev = Hsum(X);        // H(X / k) for the current k
    for (u64 k = 1; X / k > rt; k++) {
        u64 lo = max(X / (k + 1), rt);
        double hlo = Hsum(lo);
        s += (ld)C6(k) * ((ld)hprev - (ld)hlo);
        hprev = hlo;
    }
    return s;
}

// ----------------------------------------------------------------------------------------------
// the maps
// ----------------------------------------------------------------------------------------------
static inline u64 Tc(u64 x, int c) { return (x & 1) ? (3 * x + c) / 2 : x / 2; }
static inline u64 Uc(u64 x, int c, int *v = nullptr) {           // x odd
    u64 m = 3 * x + c; int s = __builtin_ctzll(m); if (v) *v = s; return m >> s;
}
static u64 N, N2, NT;                              // N: censuses and tests; N2 >= N: tables and graphs; NT = N2 + 64
static vector<uint32_t> dt[2];                     // dt[s][n] = DT_c(n), s = 0 for c = +1, 1 for c = -1
static unordered_map<u64, u64> dtbig[2];
static u64 dt_unresolved = 0;
static u64 DT_compute(int s, u64 n) {
    if (n == 1) return 1;
    int c = s ? -1 : 1;
    if (n > NPR) { dt_unresolved++; return BIG; }
    u64 p = nth_prime(n);
    u64 r = R_odd(Uc(p, c));
    if (r == BIG) dt_unresolved++;
    return r;
}
static inline u64 DT(int s, u64 n) {
    if (n <= NT) return dt[s][n];
    if (n == BIG) return BIG;
    auto it = dtbig[s].find(n);
    if (it != dtbig[s].end()) return it->second;
    u64 r = DT_compute(s, n);
    dtbig[s][n] = r;
    return r;
}

// ----------------------------------------------------------------------------------------------
// JSON output helpers
// ----------------------------------------------------------------------------------------------
static string J;
static void jraw(const string &s) { J += s; }
static string jq(const string &s) { return "\"" + s + "\""; }
template <class T> static string jarr(const vector<T> &v) {
    string s = "[";
    for (size_t i = 0; i < v.size(); i++) { if (i) s += ","; s += to_string(v[i]); }
    return s + "]";
}
static string jd(ld x) { char b[64]; snprintf(b, sizeof b, "%.12Lg", x); return string(b); }
static string jarrd(const vector<ld> &v) {
    string s = "[";
    for (size_t i = 0; i < v.size(); i++) { if (i) s += ","; s += jd(v[i]); }
    return s + "]";
}
static void dump(const string &dir, const string &name, const void *p, size_t bytes) {
    string fn = dir + "/" + name;
    FILE *f = fopen(fn.c_str(), "wb");
    if (!f || fwrite(p, 1, bytes, f) != bytes) { fprintf(stderr, "cannot write %s\n", fn.c_str()); exit(1); }
    fclose(f);
}

static const int DL[37] = {-30, -27, -24, -21, -18, -15, -12, -11, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1, 0,
                           1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 15, 18, 21, 24, 27, 30};
static const u64 CYC17[7] = {17, 25, 37, 55, 41, 61, 91};
static inline int ucycle_class(u64 x, int c) {     // 0 if the odd x is not on a cycle of U_c, else the least member
    if (x == 1) return 1;
    if (c == 1) return 0;
    if (x == 5 || x == 7) return 5;
    for (u64 y : CYC17) if (x == y) return 17;
    return 0;
}

int main(int argc, char **argv) {
    map<string, string> arg;
    for (int i = 1; i < argc; i++) { string a = argv[i]; size_t e = a.find('='); if (e != string::npos) arg[a.substr(0, e)] = a.substr(e + 1); }
    auto geti = [&](const char *k, u64 d) { return arg.count(k) ? strtoull(arg[k].c_str(), 0, 10) : d; };
    N = geti("N", 10000000);
    u64 NCH = geti("NCH", 100000000);              // range of the coupling census
    u64 NB = geti("NB", 1000000);                  // range of test B
    int LIMLOG = (int)geti("LIMLOG", 33);
    u64 E2STEP = geti("E2STEP", 100), E2MAX = geti("E2MAX", N);
    u64 X0 = geti("X0", 100000000), XL = geti("XL", 3000000);
    string OUT = arg.count("OUT") ? arg["OUT"] : ".";
    N2 = max(N, geti("N2", 30000000));
    NT = N2 + 64;
    auto T0 = chrono::steady_clock::now();
    auto stamp = [&](const char *what) {
        fprintf(stderr, "%8.1f s  %s\n", chrono::duration<double>(chrono::steady_clock::now() - T0).count(), what);
    };
    build_primes(LIMLOG, max<u64>(NT + 64, 1000));
    if (NCH > NPR - 2) NCH = NPR - 2;
    if (X0 + XL > GLIM || NT + 64 > NPR) { fprintf(stderr, "parameters out of range of the prime table\n"); return 1; }
    stamp("prime table");
    jraw("{\n");
    jraw(jq("params") + ":{\"N\":" + to_string(N) + ",\"N2\":" + to_string(N2) + ",\"NCH\":" + to_string(NCH) + ",\"NB\":" + to_string(NB) +
         ",\"LIMLOG\":" + to_string(LIMLOG) + ",\"E2STEP\":" + to_string(E2STEP) + ",\"E2MAX\":" + to_string(E2MAX) +
         ",\"X0\":" + to_string(X0) + ",\"XL\":" + to_string(XL) + "},\n");
    jraw(jq("primes_below_LIM") + ":" + to_string(NPR) + ",\n");

    // ------------------------------------------------------------------------------------------
    // 1. tables of DT_c and one-step statistics
    // ------------------------------------------------------------------------------------------
    jraw(jq("dt") + ":{");
    for (int s = 0; s < 2; s++) {
        int c = s ? -1 : 1;
        dt[s].assign(NT + 1, 0);
        dt[s][1] = 1;
        vector<uint8_t> vv(NT + 1, 0);
        u64 cnt_half_prime = 0, cnt_up = 0, cnt_comp = 0, cnt_J_ge = 0, sum_v = 0, cnt_y1 = 0, cnt_yprime = 0;
        ld s_ln = 0, s_lnPn = 0, s_gy = 0, s_lnJ = 0, s_corr = 0;
        for (u64 n = 2; n <= NT; n++) {
            u64 p = PA[n]; int v; u64 y = Uc(p, c, &v);
            vv[n] = (uint8_t)v;
            u64 r = R_odd(y);
            if (r == BIG || r >= (1ULL << 32)) { dt_unresolved++; r = 0; }
            dt[s][n] = (uint32_t)r;
            if (n > N) continue;
            if (v == 1 && is_prime(y)) cnt_half_prime++;
            if (r > n) cnt_up++;
            sum_v += v;
            s_ln += logl((ld)r / (ld)n);
            s_lnPn += logl((ld)p / (ld)n);
            s_gy += logl((ld)y / (ld)r);
            s_corr += logl(1.0L + (ld)c / (3.0L * (ld)p));
            if (y == 1) cnt_y1++;
            else if (is_prime(y)) cnt_yprime++;
            else {
                cnt_comp++;
                u64 q = nth_prime(r);
                s_lnJ += logl((ld)q / (ld)y);
                if (q >= y) cnt_J_ge++;
            }
        }
        dump(OUT, s ? "v_minus.u8" : "v_plus.u8", vv.data(), NT + 1);
        vector<u64> first(dt[s].begin() + 1, dt[s].begin() + 13);
        jraw(jq(s ? "minus" : "plus") + ":{\"first12\":" + jarr(first) + ",\"half_prime\":" + to_string(cnt_half_prime) +
             ",\"image_above_n\":" + to_string(cnt_up) + ",\"sum_v\":" + to_string(sum_v) +
             ",\"sum_ln_DT_over_n\":" + jd(s_ln) + ",\"sum_ln_P_over_n\":" + jd(s_lnPn) + ",\"sum_g_y\":" + jd(s_gy) +
             ",\"sum_ln_1_plus_c_over_3p\":" + jd(s_corr) +
             ",\"y_is_1\":" + to_string(cnt_y1) + ",\"y_prime\":" + to_string(cnt_yprime) + ",\"y_composite\":" + to_string(cnt_comp) +
             ",\"sum_ln_J_over_y\":" + jd(s_lnJ) + ",\"J_at_least_y\":" + to_string(cnt_J_ge) + "}" + (s ? "" : ","));
    }
    jraw("},\n");
    stamp("dt tables");

    // ------------------------------------------------------------------------------------------
    // 2. functional graphs of DT_c on the starts 1..NT; the statistics are taken after the starts <= N and <= N2
    // ------------------------------------------------------------------------------------------
    vector<uint8_t> basin[2], trans[2];
    jraw(jq("graph") + ":{");
    for (int s = 0; s < 2; s++) {
        vector<uint8_t> &cy = basin[s], &tr = trans[s];
        cy.assign(NT + 1, 255); tr.assign(NT + 1, 0);
        vector<uint32_t> gate(NT + 1, 0);            // the index with transient 1 on the way to the cycle; 0 on a cycle
        struct Big { int id, t; u64 gate; };
        unordered_map<u64, Big> big;                 // nodes above NT: id 254 while on the current path, 253 failed
        vector<vector<u64>> cycles;
        vector<u64> path;
        u64 maxval = 0, failed = 0, maxval_N = 0, failed_N = 0, maxval_N2 = 0, failed_N2 = 0, big_N2 = 0;
        for (u64 st = 1; st <= NT; st++) {
            if (st == N + 1) { maxval_N = maxval; failed_N = failed; }
            if (st == N2 + 1) { maxval_N2 = maxval; failed_N2 = failed; big_N2 = big.size(); }
            if (cy[st] != 255) continue;
            path.clear();
            u64 x = st, g = 0; int id = -1, t = 0; bool bad = false;
            for (;;) {
                if (x == BIG) { bad = true; break; }
                if (x > maxval) maxval = x;
                int cur, curt; u64 curg;
                if (x <= NT) { cur = cy[x]; curt = tr[x]; curg = gate[x]; }
                else { auto it = big.find(x); if (it == big.end()) { cur = 255; curt = 0; curg = 0; } else { cur = it->second.id; curt = it->second.t; curg = it->second.gate; } }
                if (cur == 254) {                    // closed a new cycle
                    size_t k = path.size(); while (path[k - 1] != x) k--; k--;
                    vector<u64> cyc(path.begin() + k, path.end());
                    id = (int)cycles.size(); cycles.push_back(cyc);
                    for (size_t j = k; j < path.size(); j++) { u64 z = path[j]; if (z <= NT) { cy[z] = (uint8_t)id; tr[z] = 0; gate[z] = 0; } else big[z] = {id, 0, 0}; }
                    path.resize(k); t = 0; g = 0;
                    break;
                }
                if (cur == 253) { bad = true; break; }
                if (cur != 255) { id = cur; t = curt; g = curg; break; }
                if (x <= NT) cy[x] = 254; else big[x] = {254, 0, 0};
                path.push_back(x);
                x = DT(s, x);
            }
            if (bad) { failed++; for (u64 z : path) { if (z <= NT) cy[z] = 253; else big[z] = {253, 0, 0}; } continue; }
            for (size_t j = path.size(); j-- > 0;) {
                u64 z = path[j]; t++;
                if (t == 1) g = z;
                if (t > 250 || g >= (1ULL << 32)) { fprintf(stderr, "transient too long or gate too large\n"); return 1; }
                if (z <= NT) { cy[z] = (uint8_t)id; tr[z] = (uint8_t)t; gate[z] = (uint32_t)g; } else big[z] = {id, t, g};
            }
        }
        // relabel the cycles by their least element
        size_t nc = cycles.size();
        vector<size_t> ord(nc); iota(ord.begin(), ord.end(), 0);
        for (auto &cyc : cycles) rotate(cyc.begin(), min_element(cyc.begin(), cyc.end()), cyc.end());
        sort(ord.begin(), ord.end(), [&](size_t a, size_t b) { return cycles[a][0] < cycles[b][0]; });
        vector<int> newid(nc); for (size_t i = 0; i < nc; i++) newid[ord[i]] = (int)i;
        vector<u64> cnt(nc, 0), cnt2(nc, 0), longest(nc, 0), least(nc, 0);
        for (u64 n = 1; n <= NT; n++) {
            if (cy[n] >= 253) continue;
            cy[n] = (uint8_t)newid[cy[n]];
            int b = cy[n];
            if (n <= N2) cnt2[b]++;
            if (n > N) continue;
            cnt[b]++;
            if (tr[n] > longest[b] || least[b] == 0) { longest[b] = tr[n]; least[b] = n; }
        }
        string cs = "[";
        for (size_t i = 0; i < nc; i++) {
            if (i) cs += ",";
            cs += "{\"cycle\":" + jarr(cycles[ord[i]]) + ",\"basin\":" + to_string(cnt[i]) + ",\"longest_transient\":" + to_string(longest[i]) +
                  ",\"least_start_attaining_it\":" + to_string(least[i]) + ",\"basin_to_N2\":" + to_string(cnt2[i]) + "}";
        }
        cs += "]";
        jraw(jq(s ? "minus" : "plus") + ":{\"cycles\":" + cs + ",\"failed_starts\":" + to_string(failed_N) + ",\"failed_starts_to_N2\":" + to_string(failed_N2) +
             ",\"largest_value_visited\":" + to_string(maxval_N) + ",\"largest_value_visited_to_N2\":" + to_string(maxval_N2) +
             ",\"values_above_N2_plus_64_visited_to_N2\":" + to_string(big_N2) + "}" + (s ? "" : ","));
        dump(OUT, s ? "basin_minus.u8" : "basin_plus.u8", cy.data(), NT + 1);
        dump(OUT, s ? "trans_minus.u8" : "trans_plus.u8", tr.data(), NT + 1);
        dump(OUT, s ? "gate_minus.u32" : "gate_plus.u32", gate.data(), 4 * (NT + 1));
        dump(OUT, s ? "dt_minus.u32" : "dt_plus.u32", dt[s].data(), 4 * (NT + 1));
    }
    jraw("},\n");
    jraw(jq("dt_unresolved_after_graph") + ":" + to_string(dt_unresolved) + ",\n");
    stamp("graphs");

    // ------------------------------------------------------------------------------------------
    // 3. coupling census: T-coupling length ell and U-coupling length lam, 2 <= n <= NCH
    //    lam = 255 means infinite (the U-orbit through primes enters the prime cycle {5, 7} of U_-)
    // ------------------------------------------------------------------------------------------
    vector<uint8_t> ell[2], lam[2];
    for (int s = 0; s < 2; s++) { ell[s].assign(NT + 1, 0); lam[s].assign(NT + 1, 0); }
    {
        vector<u64> cps;
        for (u64 cp : {(u64)60000, (u64)100000, (u64)1000000, (u64)10000000, (u64)100000000}) if (cp < NCH) cps.push_back(cp);
        if (N < NCH && find(cps.begin(), cps.end(), N) == cps.end()) cps.push_back(N);
        cps.push_back(NCH);
        sort(cps.begin(), cps.end());
        const int KM = 40;
        u64 hE[2][KM] = {}, hL[2][KM] = {}, hInf[2] = {}, firstE[2][KM] = {}, firstL[2][KM] = {}, byv[2][KM] = {};
        u64 firstEp[2][KM] = {}, firstLp[2][KM] = {};
        u64 firstInf[2] = {0, 0};
        string cpjs[2];
        size_t ci = 0;
        u64 n = 1;
        size_t nw = pb.size();
        for (size_t w = 0; w < nw && n < NCH; w++) {
            u64 word = pb[w];
            while (word && n < NCH) {
                int b = __builtin_ctzll(word); word &= word - 1;
                u64 p = 2 * (w * 64 + b) + 1;
                n++;
                for (int s = 0; s < 2; s++) {
                    int c = s ? -1 : 1;
                    int e = 0; u64 x = p;
                    for (;;) { u64 y = (3 * x + c) / 2; if (!(y & 1) || !is_prime(y)) break; x = y; e++; }
                    int l = 0; x = p; bool inf = false; int v1 = 0;
                    for (;;) {
                        if (c == -1 && (x == 5 || x == 7)) { inf = true; break; }
                        int v; u64 y = Uc(x, c, &v);
                        if (y == 1 || !is_prime(y)) break;
                        if (l == 0) v1 = v;
                        x = y; l++;
                    }
                    if (e >= KM || l >= KM) { fprintf(stderr, "chain too long\n"); return 1; }
                    hE[s][e]++; if (!firstE[s][e]) { firstE[s][e] = n; firstEp[s][e] = p; }
                    if (inf) { hInf[s]++; if (!firstInf[s]) firstInf[s] = n; }
                    else { hL[s][l]++; if (!firstL[s][l]) { firstL[s][l] = n; firstLp[s][l] = p; } }
                    if (l >= 1 || inf) { int vv = inf && l == 0 ? Uc(p, c, &v1), v1 : v1; byv[s][min(vv, KM - 1)]++; }
                    if (n <= NT) { ell[s][n] = (uint8_t)e; lam[s][n] = inf ? 255 : (uint8_t)l; }
                }
                if (ci < cps.size() && n == cps[ci]) {
                    for (int s = 0; s < 2; s++) {
                        vector<u64> a(hE[s], hE[s] + KM), bb(hL[s], hL[s] + KM), fa(firstE[s], firstE[s] + KM), fb(firstL[s], firstL[s] + KM), bv(byv[s], byv[s] + KM);
                        vector<u64> fap(firstEp[s], firstEp[s] + KM), fbp(firstLp[s], firstLp[s] + KM);
                        while (a.size() > 1 && a.back() == 0) a.pop_back();
                        while (bb.size() > 1 && bb.back() == 0) bb.pop_back();
                        while (bv.size() > 1 && bv.back() == 0) bv.pop_back();
                        fa.resize(a.size()); fb.resize(bb.size()); fap.resize(a.size()); fbp.resize(bb.size());
                        if (!cpjs[s].empty()) cpjs[s] += ",";
                        cpjs[s] += "{\"n_max\":" + to_string(n) + ",\"p_max\":" + to_string(p) + ",\"ell_hist\":" + jarr(a) + ",\"ell_first_n\":" + jarr(fa) + ",\"ell_first_p\":" + jarr(fap) +
                                   ",\"lam_hist\":" + jarr(bb) + ",\"lam_first_n\":" + jarr(fb) + ",\"lam_first_p\":" + jarr(fbp) + ",\"lam_infinite\":" + to_string(hInf[s]) +
                                   ",\"lam_infinite_first_n\":" + to_string(firstInf[s]) + ",\"first_step_prime_by_v\":" + jarr(bv) + "}";
                    }
                    ci++;
                }
            }
        }
        jraw(jq("coupling") + ":{\"plus\":[" + cpjs[0] + "],\"minus\":[" + cpjs[1] + "]},\n");
        for (int s = 0; s < 2; s++) {
            dump(OUT, s ? "ell_minus.u8" : "ell_plus.u8", ell[s].data(), NT + 1);
            dump(OUT, s ? "lam_minus.u8" : "lam_plus.u8", lam[s].data(), NT + 1);
        }
    }
    stamp("coupling census");

    // ------------------------------------------------------------------------------------------
    // 4. agreement of a_k = DT^k(n) with b_k = R(U^k(P(n))), and tests A, B', B
    // ------------------------------------------------------------------------------------------
    jraw(jq("agreement") + ":{");
    for (int s = 0; s < 2; s++) {
        int c = s ? -1 : 1;
        vector<uint8_t> alpha(NT + 1, 0);            // 255 = agreement for ever; 254 = at least 64 soft steps (never seen)
        u64 pop = 0, popB = 0, absorbed = 0, inf_coupled = 0, m_small = 0, soft_total = 0, unresolved_big_index = 0, m_unresolved = 0;
        u64 E[37] = {}, Jc[37] = {}, M[37] = {}, Mp[37] = {}, Ms[37] = {};
        const int ND = 6;                            // n <= 10^3, (10^3, 10^4], ..., (10^6, 10^7], above 10^7
        u64 Ed[ND][37] = {}, Jd[ND][37] = {}, Md[ND][37] = {}, popd[ND] = {};
        u64 mi_hist[7] = {}, mj_hist[25] = {};       // for d = 0: least i and least j of a meeting
        string softlist; u64 softlisted = 0;
        u64 maxa = 0;
        for (u64 n = 2; n <= N; n++) {
            u64 p = PA[n];
            if (lam[s][n] == 255) { alpha[n] = 255; inf_coupled++; continue; }
            u64 x = p; int l = lam[s][n];
            for (int i = 0; i < l; i++) x = Uc(x, c);
            u64 y = Uc(x, c);                        // not prime
            if (y == 1) { alpha[n] = 255; absorbed++; continue; }
            u64 m = R_odd(y);
            if (m == BIG || m + 64 > NPR) { m_unresolved++; continue; }   // never seen; counted, not dropped silently
            u64 x1 = Uc(y, c);
            u64 b1 = R_odd(x1);
            u64 a1 = DT(s, m);
            int al = l + 1;
            if (same(a1, b1)) {
                soft_total++;
                u64 a = a1, xx = x1; int extra = 1; bool forever = false;
                for (; extra < 64; extra++) {
                    if (a == 1 && xx == 1) { forever = true; break; }
                    u64 a2 = DT(s, a); xx = Uc(xx, c); u64 b2 = R_odd(xx);
                    if (!same(a2, b2)) break;
                    a = a2;
                }
                al = forever ? 255 : (extra >= 64 ? 254 : l + 1 + extra);
                if (softlisted < 80) {
                    if (softlisted) softlist += ",";
                    softlist += "[" + to_string(n) + "," + to_string(l) + "," + to_string(y) + "," + to_string(m) + "," + to_string(x1) + "," + to_string(a1) + "," + to_string(al) + "]";
                    softlisted++;
                }
            }
            alpha[n] = (uint8_t)al;
            if (m < 33) { m_small++; continue; }
            pop++;
            int dec = n <= 1000 ? 0 : n <= 10000 ? 1 : n <= 100000 ? 2 : n <= 1000000 ? 3 : n <= 10000000 ? 4 : 5;
            popd[dec]++;
            // test A
            u64 ad[37][6];
            for (int k = 0; k < 37; k++) {
                ad[k][0] = DT(s, m + DL[k]);
                if (same(ad[k][0], b1)) { E[k]++; Ed[dec][k]++; }
            }
            // test B': does the real orbit pass through P(m + d)?
            u64 plo = nth_prime(m - 30), phi = nth_prime(m + 30);
            u64 xs[25]; xs[0] = y;
            for (int j = 1; j <= 24; j++) xs[j] = Uc(xs[j - 1], c);
            u64 seenJ = 0;
            for (int j = 1; j <= 24; j++) {
                u64 z = xs[j];
                if (z < plo || z > phi || !is_prime(z)) continue;
                i64 d = (i64)tab_pi(z) - (i64)m;
                for (int k = 0; k < 37; k++) if (DL[k] == d && !((seenJ >> k) & 1)) { seenJ |= 1ULL << k; Jc[k]++; Jd[dec][k]++; }
            }
            // test B
            if (n <= NB) {
                popB++;
                u64 bs[25]; bool bp[25];
                for (int j = 1; j <= 24; j++) { bs[j] = j == 1 ? b1 : R_odd(xs[j]); bp[j] = is_prime(xs[j]); }
                for (int k = 0; k < 37; k++) {
                    for (int i = 1; i < 6; i++) ad[k][i] = DT(s, ad[k][i - 1]);
                    for (int i = 0; i < 6; i++) { if (ad[k][i] == BIG || ad[k][i] > NPR) unresolved_big_index++; else if (ad[k][i] > maxa) maxa = ad[k][i]; }
                    if (same(ad[k][0], b1)) continue;
                    bool hit = false, hitp = false, hits = false; int fi = 0, fj = 0;
                    for (int i = 0; i < 6; i++) {
                        u64 a = ad[k][i]; if (a < 2 || a == BIG) continue;
                        for (int j = 1; j <= 24; j++) if (bs[j] == a) {
                            if (!hit) { fi = i + 1; fj = j; }
                            hit = true; if (bp[j]) hitp = true; if (j == i + 1) hits = true;
                        }
                    }
                    if (hit) { M[k]++; Md[dec][k]++; if (k == 18) { mi_hist[fi]++; mj_hist[fj]++; } }
                    if (hitp) Mp[k]++;
                    if (hits) Ms[k]++;
                }
            }
        }
        auto row = [&](u64 *a) { return jarr(vector<u64>(a, a + 37)); };
        string dec_s = "[";
        for (int d = 0; d < ND; d++) {
            if (d) dec_s += ",";
            dec_s += "{\"population\":" + to_string(popd[d]) + ",\"E\":" + row(Ed[d]) + ",\"J\":" + row(Jd[d]) + ",\"M\":" + row(Md[d]) + "}";
        }
        dec_s += "]";
        jraw(jq(s ? "minus" : "plus") + ":{\"population\":" + to_string(pop) + ",\"population_B\":" + to_string(popB) +
             ",\"coupled_for_ever\":" + to_string(inf_coupled) + ",\"y_is_1\":" + to_string(absorbed) + ",\"m_below_33\":" + to_string(m_small) + ",\"m_unresolved\":" + to_string(m_unresolved) +
             ",\"soft_agreements_at_first_free_step\":" + to_string(soft_total) + ",\"soft_list\":[" + softlist + "]" +
             ",\"E\":" + row(E) + ",\"J\":" + row(Jc) + ",\"M\":" + row(M) + ",\"M_prime\":" + row(Mp) + ",\"M_same_index\":" + row(Ms) +
             ",\"by_decade\":" + dec_s + ",\"d0_first_meeting_i\":" + jarr(vector<u64>(mi_hist, mi_hist + 7)) +
             ",\"d0_first_meeting_j\":" + jarr(vector<u64>(mj_hist, mj_hist + 25)) +
             ",\"largest_derivative_value_in_B\":" + to_string(maxa) + ",\"unresolved_index_beyond_table\":" + to_string(unresolved_big_index) + "}" + (s ? "" : ","));
        dump(OUT, s ? "alpha_minus.u8" : "alpha_plus.u8", alpha.data(), NT + 1);
        stamp("agreement and tests A, B', B");
    }
    jraw("},\n");
    jraw(jq("dt_unresolved_total") + ":" + to_string(dt_unresolved) + ",\n");

    // ------------------------------------------------------------------------------------------
    // 5. real orbits of P(n), n <= NT: class, odd steps to the cycle, return indices, five-step squares
    // ------------------------------------------------------------------------------------------
    jraw(jq("real") + ":{");
    for (int s = 0; s < 2; s++) {
        int c = s ? -1 : 1;
        const u64 TS = 1 << 21;
        vector<uint16_t> ust(TS, 0); vector<uint8_t> uend(TS, 0);      // odd x < TS: U-steps to the first cycle member, and that member
        vector<u64> umx(TS, 0);                                       // odd x < TS: the largest value on that stretch, x included
        u64 unresolved = 0, maxreal = 0;
        for (u64 x = 1; x < TS; x += 2) {
            u64 z = x, mx = x; int k = 0;
            while (!ucycle_class(z, c)) { z = Uc(z, c); k++; if (z > mx) mx = z; if (z > (1ULL << 60) || k > 60000) { unresolved++; break; } }
            ust[x] = (uint16_t)k; uend[x] = (uint8_t)z; umx[x] = mx;
        }
        vector<uint8_t> rc(NT + 1, 0);
        vector<uint16_t> us(NT + 1, 0);
        ld s_lnn = 0, s_lnRend = 0; u64 s_steps = 0;
        ld d_lnn[8] = {}, d_lnRend[8] = {}; u64 d_steps[8] = {}, d_cnt[8] = {};
        map<int, u64> endcount;
        vector<u64> returns; u64 ret_undefined = 0;
        vector<u64> sq5;
        for (u64 n = 2; n <= NT; n++) {
            u64 p = PA[n];
            // U-orbit to the cycle
            u64 z = p, mx = p; u64 k = 0;
            while (z >= TS) { z = Uc(z, c); k++; if (z > mx) mx = z; if (z > (1ULL << 60)) { unresolved++; break; } }
            if (z < TS) { if (umx[z] > mx) mx = umx[z]; k += ust[z]; z = uend[z]; }
            if (n <= N2 && mx > maxreal) maxreal = mx;
            us[n] = (uint16_t)min<u64>(k, 65535);
            // class
            if (c == 1) {
                u64 t = p; while (t > 23) t = Tc(t, c);
                rc[n] = (uint8_t)t;
            } else rc[n] = (uint8_t)ucycle_class(z, c);
            // return index: the first value at or below n on the T-orbit of P(n) equals n
            {
                u64 t = p; int guard = 0; bool undef = false;
                while (t > n) {
                    t = Tc(t, c);
                    if (c == -1 && (t == 5 || t == 17) && t > n) { undef = true; break; }
                    if (++guard > 100000) { undef = true; unresolved++; break; }
                }
                if (undef) { if (n <= N2) ret_undefined++; }
                else if (t == n && n <= N2) returns.push_back(n);
            }
            if (n > N) continue;
            u64 rend = R_odd(z);
            s_steps += k; s_lnn += logl((ld)n); s_lnRend += logl((ld)rend);
            int dec = 0; for (u64 q = 10; q <= n && dec < 7; q *= 10) dec++;
            d_steps[dec] += k; d_lnn[dec] += logl((ld)n); d_lnRend[dec] += logl((ld)rend); d_cnt[dec]++;
            endcount[(int)z]++;
            // five-step square
            {
                u64 a = n, b = p;
                for (int i = 0; i < 5; i++) { a = Tc(a, c); b = Tc(b, c); }
                if (a >= 1 && a <= NPR && nth_prime(a) == b) sq5.push_back(n);
            }
        }
        string ec = "{"; bool f1 = true;
        for (auto &kv : endcount) { if (!f1) ec += ","; f1 = false; ec += jq(to_string(kv.first)) + ":" + to_string(kv.second); }
        ec += "}";
        string ds = "[";
        for (int d = 0; d < 8; d++) {
            if (!d_cnt[d]) continue;
            if (ds.size() > 1) ds += ",";
            ds += "{\"decade\":" + to_string(d) + ",\"starts\":" + to_string(d_cnt[d]) + ",\"odd_steps\":" + to_string(d_steps[d]) +
                  ",\"sum_ln_n\":" + jd(d_lnn[d]) + ",\"sum_ln_R_end\":" + jd(d_lnRend[d]) + "}";
        }
        ds += "]";
        jraw(jq(s ? "minus" : "plus") + ":{\"odd_steps_total\":" + to_string(s_steps) + ",\"sum_ln_n\":" + jd(s_lnn) + ",\"sum_ln_R_end\":" + jd(s_lnRend) +
             ",\"by_decade\":" + ds + ",\"end_counts\":" + ec + ",\"largest_real_value\":" + to_string(maxreal) + ",\"unresolved\":" + to_string(unresolved) +
             ",\"return_indices\":" + jarr(returns) + ",\"return_undefined\":" + to_string(ret_undefined) + ",\"five_step_squares\":" + jarr(sq5) + "}" + (s ? "" : ","));
        dump(OUT, s ? "rcls_minus.u8" : "rcls_plus.u8", rc.data(), NT + 1);
        dump(OUT, s ? "usteps_minus.u16" : "usteps_plus.u16", us.data(), 2 * (NT + 1));
    }
    jraw("},\n");
    stamp("real orbits");

    // ------------------------------------------------------------------------------------------
    // 6. test E1: q | U^i(P(n)) for q = 5, 7, 11, 13 and i = 1..12, over 7 <= n <= N
    // ------------------------------------------------------------------------------------------
    jraw(jq("E1") + ":{");
    for (int s = 0; s < 2; s++) {
        int c = s ? -1 : 1;
        static const int Q[4] = {5, 7, 11, 13};
        u64 F[4][13] = {}; u64 cnt = 0;
        for (u64 n = 7; n <= N; n++) {
            u64 x = PA[n]; cnt++;
            for (int i = 1; i <= 12; i++) {
                x = Uc(x, c);
                for (int k = 0; k < 4; k++) if (x % Q[k] == 0) F[k][i]++;
            }
        }
        string r = "{\"starts\":" + to_string(cnt);
        for (int k = 0; k < 4; k++) r += ",\"" + to_string(Q[k]) + "\":" + jarr(vector<u64>(F[k] + 1, F[k] + 13));
        jraw(jq(s ? "minus" : "plus") + ":" + r + "}" + (s ? "" : ","));
    }
    jraw("},\n");

    // ------------------------------------------------------------------------------------------
    // 7. test E2: g = ln(x/R(x)) along orbits against the translates x + 6t, t = -2, -1, 1, 2
    // ------------------------------------------------------------------------------------------
    // size bins [2^a (8+r)/8, 2^a (9+r)/8), 9 <= a < LIMLOG, 0 <= r < 8: exact mean of g and exact share of primes
    // among the integers prime to 6 of the bin
    build_H();
    int GLOG = min(LIMLOG, 32);
    int NBIN = (GLOG - 9) * 8;
    vector<double> Gref(NBIN), Pref(NBIN);
    {
        ld sprev = 0; u64 cprev = 0, piprev = 0;
        for (int bin = 0; bin <= NBIN; bin++) {
            int a = 9 + bin / 8, r = bin % 8;
            u64 A = (u64)(8 + r) << (a - 3);
            ld sa = S_exact(A - 1); u64 ca = C6(A - 1), pa = tab_pi(A - 1);
            if (bin) { Gref[bin - 1] = (double)((sa - sprev) / (ld)(ca - cprev)); Pref[bin - 1] = (double)(pa - piprev) / (double)(ca - cprev); }
            sprev = sa; cprev = ca; piprev = pa;
        }
    }
    stamp("exact size bins");
    {
        string a = "[", b = "[";
        for (int i = 0; i < NBIN; i++) { if (i) { a += ","; b += ","; } a += jd(Gref[i]); b += jd(Pref[i]); }
        jraw(jq("bins") + ":{\"first_octave\":9,\"per_octave\":8,\"mean_g\":" + a + "],\"prime_share\":" + b + "]},\n");
    }
    jraw(jq("E2") + ":{");
    for (int s = 0; s < 2; s++) {
        int c = s ? -1 : 1;
        const int IS = 17, HB = 48;
        u64 cnt[IS] = {}, drop_small[IS] = {}, drop_big[IS] = {}, prime0[IS] = {}, primet[IS] = {}, om0[IS] = {}, omt[IS] = {};
        ld sg0[IS] = {}, sg0q[IS] = {}, sgt[IS] = {}, sd[IS] = {}, sdq[IS] = {}, slnx[IS] = {};
        ld srho[IS] = {}; u64 crho[IS] = {}, sv[IS] = {};
        u64 hist0[HB] = {}, histt[HB] = {};
        ld bulk_s = 0, bulk_q = 0; u64 bulk_n = 0;
        u64 cntg[IS] = {}, dropg[IS] = {}, primeg[IS] = {}; ld sdg[IS] = {}, sdgq[IS] = {}, spref[IS] = {}, sgref[IS] = {};
        ld bulkg_s = 0, bulkg_q = 0; u64 bulkg_n = 0;
        u64 orbits = 0;
        for (u64 n = E2STEP; n <= E2MAX && n <= N; n += E2STEP) {
            orbits++;
            u64 x = PA[n];
            ld bsum = 0, bsumg = 0; int bcnt = 0, bcntg = 0;
            double gprev = 0; bool prev_ok = false; int vprev = 0; u64 xprev = 0;
            for (int i = 0; i < IS; i++) {
                double g0 = 0, gt[4]; int o0 = 0, ot[4];
                bool ok0 = g_odd(x, g0, o0), ok = false;
                if (x >= 1000) {
                    if (ok0 && x < GLIM) {
                        int a = 63 - __builtin_clzll(x), bin = (a - 9) * 8 + (int)((x >> (a - 3)) & 7);
                        double d = g0 - Gref[bin];
                        cntg[i]++; sdg[i] += d; sdgq[i] += (ld)d * d; sgref[i] += Gref[bin]; spref[i] += Pref[bin];
                        if (o0 == 1) primeg[i]++;
                        if (i >= 6) { bsumg += d; bcntg++; }
                    } else dropg[i]++;
                }
                if (x < 1000) drop_small[i]++;
                else if (!ok0) drop_big[i]++;
                else {
                    static const int TT[4] = {-2, -1, 1, 2};
                    ok = true;
                    for (int k = 0; k < 4 && ok; k++) if (!g_odd(x + 6 * TT[k], gt[k], ot[k])) ok = false;
                    if (!ok) drop_big[i]++;
                }
                if (ok) {
                    cnt[i]++;
                    double gm = (gt[0] + gt[1] + gt[2] + gt[3]) / 4, d = g0 - gm;
                    sg0[i] += g0; sg0q[i] += (ld)g0 * g0; sgt[i] += gm; sd[i] += d; sdq[i] += (ld)d * d; slnx[i] += logl((ld)x);
                    if (o0 == 1) prime0[i]++;
                    om0[i] += o0;
                    for (int k = 0; k < 4; k++) { if (ot[k] == 1) primet[i]++; omt[i] += ot[k]; }
                    if (i >= 6) {
                        bsum += d; bcnt++;
                        int h = (int)(g0 / 0.25); hist0[min(h, HB - 1)]++;
                        for (int k = 0; k < 4; k++) { h = (int)(gt[k] / 0.25); histt[min(h, HB - 1)]++; }
                    }
                }
                // ln rho(x_{i-1}) = ln R(x_i) - ln R(x_{i-1}) - ln 2 = ln(x_i/x_{i-1}) - g(x_i) + g(x_{i-1}) - ln 2
                if (i >= 1 && ok0 && prev_ok) {
                    srho[i - 1] += logl((ld)x / (ld)xprev) - (ld)g0 + (ld)gprev - logl(2.0L);
                    crho[i - 1]++; sv[i - 1] += vprev;
                }
                prev_ok = ok0; gprev = g0; xprev = x;
                x = Uc(x, c, &vprev);
            }
            if (bcnt) { ld mm = bsum / bcnt; bulk_s += mm; bulk_q += mm * mm; bulk_n++; }
            if (bcntg) { ld mm = bsumg / bcntg; bulkg_s += mm; bulkg_q += mm * mm; bulkg_n++; }
        }
        auto ru = [&](u64 *a, int k) { return jarr(vector<u64>(a, a + k)); };
        auto rd = [&](ld *a, int k) { return jarrd(vector<ld>(a, a + k)); };
        jraw(jq(s ? "minus" : "plus") + ":{\"orbits\":" + to_string(orbits) + ",\"tuples\":" + ru(cnt, IS) + ",\"dropped_x_below_1000\":" + ru(drop_small, IS) +
             ",\"dropped_factor_above_LIM\":" + ru(drop_big, IS) + ",\"sum_g\":" + rd(sg0, IS) + ",\"sum_g_squared\":" + rd(sg0q, IS) +
             ",\"sum_g_translates\":" + rd(sgt, IS) + ",\"sum_diff\":" + rd(sd, IS) + ",\"sum_diff_squared\":" + rd(sdq, IS) + ",\"sum_ln_x\":" + rd(slnx, IS) +
             ",\"prime_orbit\":" + ru(prime0, IS) + ",\"prime_translates\":" + ru(primet, IS) + ",\"omega_orbit\":" + ru(om0, IS) + ",\"omega_translates\":" + ru(omt, IS) +
             ",\"sum_ln_rho\":" + rd(srho, IS - 1) + ",\"count_ln_rho\":" + ru(crho, IS - 1) + ",\"sum_v\":" + ru(sv, IS - 1) +
             ",\"bulk_orbits\":" + to_string(bulk_n) + ",\"bulk_sum\":" + jd(bulk_s) + ",\"bulk_sum_squared\":" + jd(bulk_q) +
             ",\"gen_count\":" + ru(cntg, IS) + ",\"gen_dropped_no_bin\":" + ru(dropg, IS) + ",\"gen_sum_diff\":" + rd(sdg, IS) +
             ",\"gen_sum_diff_squared\":" + rd(sdgq, IS) + ",\"gen_sum_ref\":" + rd(sgref, IS) + ",\"gen_prime_orbit\":" + ru(primeg, IS) +
             ",\"gen_sum_prime_share_ref\":" + rd(spref, IS) +
             ",\"gen_bulk_orbits\":" + to_string(bulkg_n) + ",\"gen_bulk_sum\":" + jd(bulkg_s) + ",\"gen_bulk_sum_squared\":" + jd(bulkg_q) +
             ",\"hist_g_orbit_steps_6_to_16\":" + ru(hist0, HB) + ",\"hist_g_translates_steps_6_to_16\":" + ru(histt, HB) + "}" + (s ? "" : ","));
    }
    jraw("},\n");
    stamp("E1, E2");

    // ------------------------------------------------------------------------------------------
    // 8. ln rho by the number of prime factors, every x prime to 6 in [X0, X0 + XL)
    // ------------------------------------------------------------------------------------------
    jraw(jq("window") + ":{");
    for (int s = 0; s < 2; s++) {
        int c = s ? -1 : 1;
        const int OC = 7;
        u64 cnt[OC] = {}, sv[OC] = {}, dropped = 0; ld srho[OC] = {}, sgx[OC] = {}, sgy[OC] = {};
        for (u64 x = X0; x < X0 + XL; x++) {
            if (x % 2 == 0 || x % 3 == 0) continue;
            double gx, gy; int ox, oy, v;
            u64 y = Uc(x, c, &v);
            if (!g_odd(x, gx, ox) || !g_odd(y, gy, oy)) { dropped++; continue; }
            int k = min(ox, OC - 1);
            cnt[k]++; sv[k] += v; sgx[k] += gx; sgy[k] += gy;
            srho[k] += logl((ld)y / (ld)x) - (ld)gy + (ld)gx - logl(2.0L);
        }
        jraw(jq(s ? "minus" : "plus") + ":{\"count\":" + jarr(vector<u64>(cnt, cnt + OC)) + ",\"sum_v\":" + jarr(vector<u64>(sv, sv + OC)) +
             ",\"sum_ln_rho\":" + jarrd(vector<ld>(srho, srho + OC)) + ",\"sum_g_x\":" + jarrd(vector<ld>(sgx, sgx + OC)) +
             ",\"sum_g_Ux\":" + jarrd(vector<ld>(sgy, sgy + OC)) + ",\"dropped\":" + to_string(dropped) +
             ",\"exact_sum_g_x\":" + jd(S_exact(X0 + XL - 1) - S_exact(X0 - 1)) + ",\"exact_count\":" + to_string(C6(X0 + XL - 1) - C6(X0 - 1)) + "}" + (s ? "" : ","));
    }
    jraw("}\n}\n");
    stamp("window");
    fputs(J.c_str(), stdout);
    return 0;
}
