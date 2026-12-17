// Index-shift conjugates of the 3x+c maps: exact enumeration helper.
//
// Build (the driver index_shift_conjugates.py does this in a temporary directory):
//   g++ -O2 -std=c++17 -o /tmp/index_shift_conjugates experiments/index_shift_conjugates.cpp
//
// Notation.  P(i) is the i-th prime, P(1)=2.  S_k is the completely multiplicative
// map with S_k(P(i)) = P(i+k); L_k is its left inverse with L_k(P(i)) = P(i-k) for
// i > k and L_k(P(i)) = 1 for i <= k (the "kill" convention).  U_c(x) is the odd part
// of 3x+c, for c = +1 or -1.
//
// Modes (each prints one JSON object on stdout):
//   selftest                 primality and factoring self-checks
//   squares K X J [file]     all (x,j), x <= X in the domain of level K, 1 <= j <= J,
//                            with U_c^j(S_K(x)) = S_K(U_c^j(x)), both signs; with a file
//                            name, every hit is also written there as "c x j y a d"
//   drops K N                first-drop times in original and level-K coordinates for
//                            2 <= n <= N, and the mean of log(Utilde_K(n)/n)
//   xdens X J                averages over x <= X in original coordinates and counts of
//                            the divisibility patterns by 5 and 7 along J odd steps
//   ndens N J                the same pattern counts for x = S_2(n), n <= N
//   leave X                  how often U_c leaves the image of S_k, k = 3..6
//   tower N                  iterates of P from 1 inside the sieve, and Matula tree heights
//
// Every decision is exact integer arithmetic.  Primality beyond the sieve uses the
// Miller-Rabin test with the first twelve primes as bases, which is a proof of
// primality for every n < 2^64 (the least composite passing all twelve exceeds
// 3.18e23: Sorenson and Webster, Math. Comp. 86 (2017), 985-1003).  Factorisations are found by trial division and Pollard rho, and every
// factor returned is certified prime by that test.  Logarithms are accumulated in
// long double and are the only floating-point quantities.

#include <algorithm>
#include <cinttypes>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <map>
#include <string>
#include <utility>
#include <vector>

typedef unsigned long long u64;
typedef __uint128_t u128;

static void die(const char *msg) {
    fprintf(stderr, "index_shift_conjugates: %s\n", msg);
    exit(2);
}

// ---------------------------------------------------------------- sieve
static u64 PLIM = 0;                // primes are tabulated up to here
static std::vector<u64> PR;         // PR[0]=2, PR[1]=3, ...
static std::vector<uint32_t> SPF;   // smallest prime factor, 0..PLIM
static std::vector<uint32_t> PIDX;  // PIDX[p] = index of p in PR, for primes p <= PLIM

static void build_sieve(u64 lim) {
    PLIM = lim;
    SPF.assign(lim + 1, 0);
    PIDX.assign(lim + 1, 0);
    for (u64 i = 2; i <= lim; i++) {
        if (SPF[i] == 0) {
            SPF[i] = (uint32_t)i;
            PIDX[i] = (uint32_t)PR.size();
            PR.push_back(i);
            if (i * i <= lim)
                for (u64 j = i * i; j <= lim; j += i)
                    if (SPF[j] == 0) SPF[j] = (uint32_t)i;
        }
    }
}

// ---------------------------------------------------------------- Montgomery arithmetic
struct Mont {
    u64 n, ninv, r2;
    explicit Mont(u64 m) : n(m) {
        ninv = m;  // inverse of m modulo 2^64 by Newton iteration (m odd)
        for (int i = 0; i < 6; i++) ninv *= 2 - m * ninv;
        u64 r = (u64)(-m) % m;  // 2^64 mod m
        r2 = (u64)((u128)r * r % m);
    }
    inline u64 reduce(u128 x) const {
        u64 q = (u64)x * ninv;
        u64 hi = (u64)(x >> 64);
        u64 mh = (u64)(((u128)q * n) >> 64);
        return hi >= mh ? hi - mh : hi - mh + n;
    }
    inline u64 mul(u64 a, u64 b) const { return reduce((u128)a * b); }
    inline u64 to(u64 a) const { return mul(a % n, r2); }
    inline u64 add(u64 a, u64 b) const {
        u64 s = a + b;
        return (s >= n || s < a) ? s - n : s;
    }
    u64 pow(u64 a, u64 e) const {  // a in Montgomery form
        u64 r = to(1);
        while (e) {
            if (e & 1) r = mul(r, a);
            a = mul(a, a);
            e >>= 1;
        }
        return r;
    }
};

static const u64 MRB[12] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37};

static bool mr_prime(u64 n) {  // deterministic for n < 2^64
    if (n < 2) return false;
    for (u64 p : MRB) {
        if (n % p == 0) return n == p;
    }
    if (n >= (1ULL << 63)) die("Miller-Rabin called beyond 2^63");
    Mont M(n);
    u64 d = n - 1;
    int s = 0;
    while (!(d & 1)) { d >>= 1; s++; }
    u64 one = M.to(1), mone = n - one;
    for (u64 a : MRB) {
        u64 x = M.pow(M.to(a), d);
        if (x == one || x == mone) continue;
        bool composite = true;
        for (int r = 1; r < s; r++) {
            x = M.mul(x, x);
            if (x == mone) { composite = false; break; }
        }
        if (composite) return false;
    }
    return true;
}

static inline bool is_prime(u64 n) {
    if (n <= PLIM) return n >= 2 && SPF[n] == n;
    return mr_prime(n);
}

static u64 gcd64(u64 a, u64 b) {
    while (b) { u64 t = a % b; a = b; b = t; }
    return a;
}

// A nontrivial factor of an odd composite n (Brent's variant of Pollard rho, fixed seeds).
static u64 rho(u64 n) {
    Mont M(n);
    for (u64 c = 1; c < 1000; c++) {
        u64 cm = M.to(c), y = M.to(2), x = y, ys = y, q = M.to(1), g = 1;
        u64 r = 1;
        const u64 m = 128;
        do {
            x = y;
            for (u64 i = 0; i < r; i++) y = M.add(M.mul(y, y), cm);
            u64 k = 0;
            do {
                ys = y;
                u64 lim = std::min(m, r - k);
                for (u64 i = 0; i < lim; i++) {
                    y = M.add(M.mul(y, y), cm);
                    q = M.mul(q, x > y ? x - y : y - x);
                }
                g = gcd64(q, n);
                k += m;
            } while (k < r && g == 1);
            r <<= 1;
        } while (g == 1);
        if (g == n) {
            do {
                ys = M.add(M.mul(ys, ys), cm);
                g = gcd64(x > ys ? x - ys : ys - x, n);
            } while (g == 1);
        }
        if (g != n) return g;
    }
    die("Pollard rho failed");
    return 0;
}

static const int NSMALL = 54;  // trial division by the primes up to 251

static void factor_rough(u64 n, std::vector<u64> &out) {  // n has no prime factor <= 251
    if (n == 1) return;
    if (n <= PLIM) {
        while (n > 1) { u64 p = SPF[n]; out.push_back(p); n /= p; }
        return;
    }
    if (mr_prime(n)) { out.push_back(n); return; }
    u64 d = rho(n);
    factor_rough(d, out);
    factor_rough(n / d, out);
}

// Prime factors of n with multiplicity, in nondecreasing order.
static void factor(u64 n, std::vector<u64> &out) {
    out.clear();
    if (n <= PLIM) {
        while (n > 1) { u64 p = SPF[n]; out.push_back(p); n /= p; }
        return;
    }
    for (int i = 0; i < NSMALL; i++) {
        u64 p = PR[i];
        while (n % p == 0) { out.push_back(p); n /= p; }
    }
    size_t k = out.size();
    factor_rough(n, out);
    std::sort(out.begin() + k, out.end());
}

static u64 next_prime(u64 p) {  // least prime > p
    if (p < PR.back()) {
        if (p < 2) return 2;
        size_t i = std::upper_bound(PR.begin(), PR.end(), p) - PR.begin();
        return PR[i];
    }
    u64 q = p + 1 + (p & 1);  // next odd number above p
    while (!mr_prime(q)) q += 2;
    return q;
}

static u64 prev_prime(u64 p) {  // greatest prime < p, for p >= 3
    if (p <= PLIM) {
        size_t i = std::lower_bound(PR.begin(), PR.end(), p) - PR.begin();
        if (i == 0) die("prev_prime below 2");
        return PR[i - 1];
    }
    u64 q = p - 1 - (p & 1);
    while (!is_prime(q)) q -= 2;
    return q;
}

static u64 shift_prime_up(u64 p, int k) {
    if (p <= PLIM && (u64)PIDX[p] + k < PR.size()) return PR[PIDX[p] + k];
    for (int i = 0; i < k; i++) p = next_prime(p);
    return p;
}

// P(i-k) for the prime p = P(i), or 1 if i <= k.
static u64 shift_prime_down(u64 p, int k) {
    if (p <= PLIM) {
        u64 i = PIDX[p];
        return i >= (u64)k ? PR[i - k] : 1;
    }
    for (int i = 0; i < k; i++) p = prev_prime(p);  // p > PLIM, so no index underflow
    return p;
}

static u64 mul_checked(u64 a, u64 b) {
    u128 t = (u128)a * b;
    if (t >> 63) die("overflow in a shifted value");
    return (u64)t;
}

static u64 L_shift(u64 n, int k) {
    static std::vector<u64> f;
    factor(n, f);
    u64 r = 1;
    for (u64 p : f) r *= shift_prime_down(p, k);
    return r;
}

static inline u64 U_step(u64 x, int c) {  // odd part of 3x+c, x odd
    if (x > (1ULL << 61)) die("overflow in an orbit");
    u64 t = 3 * x + (c > 0 ? 1 : -1);
    return t >> __builtin_ctzll(t);
}

static bool on_cycle(u64 y, int c) {
    if (y == 1) return true;
    if (c > 0) return false;
    return y == 5 || y == 7 || y == 17 || y == 25 || y == 37 || y == 55 || y == 41 || y == 61 || y == 91;
}

// ---------------------------------------------------------------- selftest
static int mode_selftest() {
    // Miller-Rabin against the sieve on every n <= PLIM, and on known strong pseudoprimes.
    u64 bad = 0;
    for (u64 n = 0; n <= PLIM; n++) {
        bool a = (n >= 2 && SPF[n] == n);
        if (mr_prime(n) != a) bad++;
    }
    const u64 spsp[5] = {2047ULL, 3215031751ULL, 2152302898747ULL, 3474749660383ULL, 341550071728321ULL};
    u64 spsp_bad = 0;
    for (u64 n : spsp) if (mr_prime(n)) spsp_bad++;
    // factor() on a deterministic stream of 64-bit values: product and primality of factors.
    u64 fbad = 0, tested = 0, z = 88172645463325252ULL;
    std::vector<u64> f;
    for (int i = 0; i < 200000; i++) {
        z ^= z << 13; z ^= z >> 7; z ^= z << 17;
        u64 n = (z >> 14) | 1;  // below 2^50
        factor(n, f);
        u64 prod = 1;
        bool ok = true;
        for (size_t t = 0; t < f.size(); t++) {
            prod *= f[t];
            if (!is_prime(f[t])) ok = false;
            if (t && f[t] < f[t - 1]) ok = false;
        }
        if (prod != n) ok = false;
        if (!ok) fbad++;
        tested++;
    }
    // next_prime / prev_prime across the sieve boundary against direct search.
    u64 nbad = 0;
    for (u64 p = PLIM - 2000; p < PLIM + 2000; p++) {
        u64 q = p + 1;
        while (!mr_prime(q)) q++;
        if (next_prime(p) != q) nbad++;
        if (mr_prime(p) && p > 3) {
            u64 r = p - 1;
            while (!mr_prime(r)) r--;
            if (prev_prime(p) != r) nbad++;
        }
    }
    printf("{\"mode\":\"selftest\",\"sieve_limit\":%llu,\"miller_rabin_mismatches\":%llu,"
           "\"pseudoprimes_accepted\":%llu,\"factor_tests\":%llu,\"factor_failures\":%llu,"
           "\"neighbour_prime_failures\":%llu}\n",
           PLIM, bad, spsp_bad, tested, fbad, nbad);
    return (bad || spsp_bad || fbad || nbad) ? 1 : 0;
}

// ---------------------------------------------------------------- squares
// Is S_k(y) == a ?  y is odd.  Exact.  Counters classify how each pair was decided.
static u64 cnt_size = 0, cnt_small = 0, cnt_mid = 0, cnt_full = 0;

static bool shift_equal(u64 y, u64 a, int k) {
    if (a < y) { cnt_size++; return false; }  // S_k(y) >= y always
    if (y == 1) { cnt_small++; return a == 1; }
    for (int i = 0; i < NSMALL; i++) {
        u64 p = PR[i], q = PR[i + k];
        int ey = 0, ea = 0;
        while (y % p == 0) { y /= p; ey++; }
        while (a % q == 0) { a /= q; ea++; }
        if (ey != ea) { cnt_small++; return false; }
    }
    if (y == 1) { cnt_mid++; return a == 1; }
    if (a < y) { cnt_mid++; return false; }
    cnt_full++;
    static std::vector<u64> f;
    f.clear();
    factor_rough(y, f);
    for (u64 p : f) {
        u64 q = shift_prime_up(p, k);
        if (a % q) return false;
        a /= q;
    }
    return a == 1;
}

static int mode_squares(int K, u64 X, int J, const char *dump_path) {
    if (K != 1 && K != 2) die("squares: K must be 1 or 2");
    if (X > PLIM) die("squares: X beyond the sieve");
    if (J < 1 || J > 62) die("squares: J out of range");
    const size_t LIST_CAP = 40;  // entries kept per class
    // Classes of nonterminal squares.  d = (halvings along the orbit of S_K(x)) - (halvings
    // along the orbit of x).  "parallel" means the two orbits have the same halving count at
    // every one of the j steps.
    enum { PARALLEL = 0, BALANCED, DNEG, D1, D2, D3PLUS, NKIND };
    const char *kind_name[NKIND] = {"parallel", "balanced_not_parallel", "d_negative", "d_1", "d_2", "d_3_or_more"};
    struct Hit { u64 x; int j; u64 y, a; int d; };
    FILE *dump = dump_path ? fopen(dump_path, "w") : nullptr;
    if (dump_path && !dump) die("squares: cannot open the dump file");
    printf("{\"mode\":\"squares\",\"K\":%d,\"X\":%llu,\"J\":%d,\"domain\":\"%s\",\"signs\":{", K, X, J,
           K == 1 ? "odd x" : "x coprime to 6");
    for (int ci = 0; ci < 2; ci++) {
        int c = ci == 0 ? 1 : -1;
        cnt_size = cnt_small = cnt_mid = cnt_full = 0;
        u64 pairs = 0, hits = 0, term_hits = 0, term_sources = 0, nonterm_hits = 0, nonterm_sources = 0;
        u64 term_off = 0;  // terminal hits whose second corner S_K(y) is not itself on a cycle
        u64 fnv = 1469598103934665603ULL;  // FNV-1a over every hit (x, j, y, a), in order of discovery
        auto mix = [&](u64 v) {
            for (int s = 0; s < 8; s++) { fnv ^= (v >> (8 * s)) & 255; fnv *= 1099511628211ULL; }
        };
        std::vector<u64> by_j(J + 1, 0), by_j_term(J + 1, 0);
        u64 klass[NKIND][2][2];
        memset(klass, 0, sizeof klass);
        std::map<int, u64> by_d;
        std::map<u64, u64> by_link;  // landing value y -> number of nonterminal hits
        std::vector<Hit> lists[NKIND], firsts, onestep, term_first, term_off_first;
        u64 n_onestep = 0;
        u64 max_a = 0, max_y = 0, max_term_source = 0, max_nonterm_x = 0;
        std::vector<int> wy(J + 1), wa(J + 1);
        for (u64 x = 1; x <= X; x += 2) {
            if (K == 2 && x % 3 == 0) continue;
            u64 y = x, a = 1;
            {  // S_K(x) from the sieve
                u64 t = x;
                while (t > 1) { u64 p = SPF[t]; a = mul_checked(a, shift_prime_up(p, K)); t /= p; }
            }
            int vy = 0, va = 0;
            bool had_term = false, had_nonterm = false, same_word = true;
            for (int j = 1; j <= J; j++) {
                {
                    if (a > (1ULL << 61)) die("overflow in an orbit");
                    u64 t = 3 * y + (c > 0 ? 1 : -1);
                    int v1 = __builtin_ctzll(t);
                    y = t >> v1; vy += v1;
                    t = 3 * a + (c > 0 ? 1 : -1);
                    int v2 = __builtin_ctzll(t);
                    a = t >> v2; va += v2;
                    if (v1 != v2) same_word = false;
                }
                pairs++;
                if (a > max_a) max_a = a;
                if (y > max_y) max_y = y;
                if (!shift_equal(y, a, K)) continue;
                hits++;
                mix(x); mix((u64)j); mix(y); mix(a);
                int d = va - vy;
                if (dump) fprintf(dump, "%d %llu %d %llu %llu %d\n", c, x, j, y, a, d);
                Hit h = {x, j, y, a, d};
                if (on_cycle(y, c)) {
                    term_hits++;
                    by_j_term[j]++;
                    if (!on_cycle(a, c)) {
                        term_off++;
                        if (term_off_first.size() < LIST_CAP) term_off_first.push_back(h);
                    }
                    if (!had_term) {
                        had_term = true;
                        term_sources++;
                        if (x > max_term_source) max_term_source = x;
                        if (term_first.size() < LIST_CAP) term_first.push_back(h);
                    }
                    continue;
                }
                nonterm_hits++;
                by_j[j]++;
                if (!had_nonterm) { had_nonterm = true; nonterm_sources++; }
                if (x > max_nonterm_x) max_nonterm_x = x;
                by_d[d]++;
                by_link[y]++;
                int kind = same_word ? PARALLEL : d == 0 ? BALANCED : d < 0 ? DNEG : d == 1 ? D1 : d == 2 ? D2 : D3PLUS;
                klass[kind][is_prime(x) ? 1 : 0][is_prime(y) ? 1 : 0]++;
                if (lists[kind].size() < LIST_CAP) lists[kind].push_back(h);
                if (firsts.size() < LIST_CAP) firsts.push_back(h);
                if (j == 1) { n_onestep++; if (onestep.size() < LIST_CAP) onestep.push_back(h); }
            }
        }
        auto plist = [&](const char *name, const std::vector<Hit> &v) {
            printf(",\"%s\":[", name);
            for (size_t i = 0; i < v.size(); i++)
                printf("%s[%llu,%d,%llu,%llu,%d]", i ? "," : "", v[i].x, v[i].j, v[i].y, v[i].a, v[i].d);
            printf("]");
        };
        printf("%s\"%s\":{\"pairs\":%llu,\"decided_by_size\":%llu,\"decided_by_primes_to_251\":%llu,"
               "\"decided_after_small_primes\":%llu,\"decided_by_full_factorisation\":%llu,"
               "\"max_orbit_value_of_x\":%llu,\"max_orbit_value_of_shift\":%llu,"
               "\"hits\":%llu,\"fnv1a_of_all_hits\":\"%016llx\","
               "\"terminal_hits\":%llu,\"terminal_sources\":%llu,\"largest_terminal_source\":%llu,"
               "\"nonterminal_hits\":%llu,\"nonterminal_sources\":%llu,\"largest_nonterminal_source\":%llu,"
               "\"one_step\":%llu,\"landing_values\":%llu,\"terminal_hits_with_shift_off_cycle\":%llu",
               ci ? "," : "", c > 0 ? "+1" : "-1", pairs, cnt_size, cnt_small, cnt_mid, cnt_full, max_y, max_a,
               hits, fnv, term_hits, term_sources, max_term_source, nonterm_hits, nonterm_sources, max_nonterm_x,
               n_onestep, (u64)by_link.size(), term_off);
        printf(",\"nonterminal_by_j\":[");
        for (int j = 1; j <= J; j++) printf("%s%llu", j > 1 ? "," : "", by_j[j]);
        printf("],\"terminal_by_j\":[");
        for (int j = 1; j <= J; j++) printf("%s%llu", j > 1 ? "," : "", by_j_term[j]);
        printf("],\"nonterminal_by_halving_difference\":[");
        {
            bool first = true;
            for (auto &kv : by_d) { printf("%s[%d,%llu]", first ? "" : ",", kv.first, kv.second); first = false; }
        }
        printf("],\"classes\":{");
        for (int k = 0; k < NKIND; k++)
            printf("%s\"%s\":{\"x_prime_y_prime\":%llu,\"x_prime_y_composite\":%llu,"
                   "\"x_composite_y_prime\":%llu,\"x_composite_y_composite\":%llu}",
                   k ? "," : "", kind_name[k], klass[k][1][1], klass[k][1][0], klass[k][0][1], klass[k][0][0]);
        printf("}");
        std::vector<std::pair<u64, u64>> links;  // (count, y)
        for (auto &kv : by_link) links.push_back({kv.second, kv.first});
        std::sort(links.begin(), links.end(), [](const std::pair<u64, u64> &p, const std::pair<u64, u64> &q) {
            return p.first != q.first ? p.first > q.first : p.second < q.second;
        });
        printf(",\"busiest_landing_values\":[");
        for (size_t i = 0; i < links.size() && i < 12; i++)
            printf("%s[%llu,%llu]", i ? "," : "", links[i].second, links[i].first);
        printf("]");
        plist("first_terminal_sources", term_first);
        plist("first_terminal_with_shift_off_cycle", term_off_first);
        plist("first_nonterminal", firsts);
        plist("first_one_step", onestep);
        for (int k = 0; k < NKIND; k++) {
            std::string nm = std::string("first_") + kind_name[k];
            plist(nm.c_str(), lists[k]);
        }
        printf("}");
    }
    printf("}}\n");
    if (dump) fclose(dump);
    return 0;
}

// ---------------------------------------------------------------- drops
static int mode_drops(int K, u64 N) {
    if (K != 1 && K != 2) die("drops: K must be 1 or 2");
    if (N > PLIM) die("drops: N beyond the sieve");
    const int DMAX = 6;  // differences are clipped to [-DMAX, DMAX]
    const u64 checkpoints[4] = {10000ULL, 100000ULL, 1000000ULL, 10000000ULL};
    printf("{\"mode\":\"drops\",\"K\":%d,\"N\":%llu,\"signs\":{", K, N);
    for (int ci = 0; ci < 2; ci++) {
        int c = ci == 0 ? 1 : -1;
        u64 runmax = 1;  // max of S_K(m) over m < n
        u64 n_inf_orig = 0, n_inf_shift = 0, both_finite = 0;
        u64 less = 0, equal = 0, more = 0;
        u64 hist[2 * DMAX + 1];
        memset(hist, 0, sizeof hist);
        u64 sum_orig = 0, sum_shift = 0, max_orig = 0, max_shift = 0, arg_orig = 0, arg_shift = 0;
        u64 one_orig = 0, one_shift = 0, factorisations = 0;
        std::vector<u64> inf_orig_list, inf_shift_list;
        long double s_up = 0, s_step = 0, s_down = 0, s_total = 0, s_second = 0;
        u64 s_v = 0, s_inc = 0;
        std::string cps;
        for (u64 n = 2; n <= N; n++) {
            u64 x0 = 1;
            {
                u64 t = n;
                while (t > 1) { u64 p = SPF[t]; x0 = mul_checked(x0, shift_prime_up(p, K)); t /= p; }
            }
            // one step: n -> L_K(U_c(S_K(n)))
            {
                u64 t3 = 3 * x0 + (c > 0 ? 1 : -1);
                int v = __builtin_ctzll(t3);
                u64 y = t3 >> v;
                u64 m = L_shift(y, K);
                long double lx = logl((long double)x0), ly = logl((long double)y);
                s_up += lx - logl((long double)n);
                s_step += ly - lx;
                s_down += logl((long double)m) - ly;
                s_total += logl((long double)m) - logl((long double)n);
                s_v += (u64)v;
                if (m > n) s_inc++;
                u64 m2 = L_shift(U_step(y, c), K);  // the second step, n_1 -> n_2
                s_second += logl((long double)m2) - logl((long double)m);
            }
            // first drops
            u64 t_orig = 0, t_shift = 0;  // 0 means not found yet
            bool inf_orig = false, inf_shift = false;
            u64 x = x0;
            int after_cycle = -1;
            for (u64 i = 1;; i++) {
                x = U_step(x, c);
                if (!t_orig && x < x0) t_orig = i;
                if (!t_shift && x <= runmax) {
                    factorisations++;
                    if (L_shift(x, K) < n) t_shift = i;
                }
                if (t_orig && t_shift) break;
                if (after_cycle < 0 && on_cycle(x, c)) after_cycle = 0;
                if (after_cycle >= 0) {
                    // The orbit is on a cycle of at most 7 points; 8 further steps see all of it.
                    if (++after_cycle > 8) {
                        if (!t_orig) inf_orig = true;
                        if (!t_shift) inf_shift = true;
                        break;
                    }
                }
                if (i > 100000) die("drops: step cap reached");
            }
            if (inf_orig) { n_inf_orig++; if (inf_orig_list.size() < 20) inf_orig_list.push_back(n); }
            if (inf_shift) { n_inf_shift++; if (inf_shift_list.size() < 20) inf_shift_list.push_back(n); }
            if (!inf_orig && !inf_shift) {
                both_finite++;
                sum_orig += t_orig;
                sum_shift += t_shift;
                if (t_orig > max_orig) { max_orig = t_orig; arg_orig = n; }
                if (t_shift > max_shift) { max_shift = t_shift; arg_shift = n; }
                if (t_orig == 1) one_orig++;
                if (t_shift == 1) one_shift++;
                long long d = (long long)t_shift - (long long)t_orig;
                if (d < 0) less++; else if (d == 0) equal++; else more++;
                if (d < -DMAX) d = -DMAX;
                if (d > DMAX) d = DMAX;
                hist[d + DMAX]++;
            }
            if (x0 > runmax) runmax = x0;
            bool is_cp = (n == N);
            for (u64 cp : checkpoints) if (n == cp) is_cp = true;
            if (is_cp) {
                char buf[512];
                long double cnt = (long double)(n - 1);
                snprintf(buf, sizeof buf,
                         "%s{\"n_max\":%llu,\"mean_log_shift_up\":%.6Lf,\"mean_log_step\":%.6Lf,"
                         "\"mean_log_shift_down\":%.6Lf,\"mean_log_total\":%.6Lf,\"mean_halvings\":%.6Lf,"
                         "\"share_increasing\":%.6Lf,\"mean_log_second_step\":%.6Lf}",
                         cps.empty() ? "" : ",", n, s_up / cnt, s_step / cnt, s_down / cnt, s_total / cnt,
                         (long double)s_v / cnt, (long double)s_inc / cnt, s_second / cnt);
                cps += buf;
            }
        }
        printf("%s\"%s\":{\"starts\":%llu,\"never_drop_original\":%llu,\"never_drop_shifted\":%llu,"
               "\"never_drop_original_list\":[",
               ci ? "," : "", c > 0 ? "+1" : "-1", N - 1, n_inf_orig, n_inf_shift);
        for (size_t i = 0; i < inf_orig_list.size(); i++) printf("%s%llu", i ? "," : "", inf_orig_list[i]);
        printf("],\"never_drop_shifted_list\":[");
        for (size_t i = 0; i < inf_shift_list.size(); i++) printf("%s%llu", i ? "," : "", inf_shift_list[i]);
        printf("],\"both_finite\":%llu,\"shifted_earlier\":%llu,\"same_time\":%llu,\"shifted_later\":%llu,"
               "\"sum_original\":%llu,\"sum_shifted\":%llu,\"max_original\":[%llu,%llu],\"max_shifted\":[%llu,%llu],"
               "\"drop_at_first_step_original\":%llu,\"drop_at_first_step_shifted\":%llu,"
               "\"factorisations\":%llu,\"difference_histogram_clipped_at_6\":[",
               both_finite, less, equal, more, sum_orig, sum_shift, arg_orig, max_orig, arg_shift, max_shift,
               one_orig, one_shift, factorisations);
        for (int i = 0; i < 2 * DMAX + 1; i++) printf("%s%llu", i ? "," : "", hist[i]);
        printf("],\"one_step_means\":[%s]}", cps.c_str());
    }
    printf("}}\n");
    return 0;
}

// ---------------------------------------------------------------- xdens / ndens
static u64 L_small(u64 n, int k) {  // n <= PLIM
    u64 r = 1;
    while (n > 1) { u64 p = SPF[n]; r *= shift_prime_down(p, k); n /= p; }
    return r;
}

static void print_patterns(const std::vector<u64> &cnt, int J) {
    int B = 1 << (J + 1);
    printf("[");
    bool first = true;
    for (int b5 = 0; b5 < B; b5++)
        for (int b7 = 0; b7 < B; b7++)
            if (cnt[b5 * B + b7]) {
                printf("%s[%d,%d,%llu]", first ? "" : ",", b5, b7, cnt[b5 * B + b7]);
                first = false;
            }
    printf("]");
}

static int mode_xdens(u64 X, int J) {
    if ((3 * X + 1) / 2 > PLIM) die("xdens: X too large for the sieve");
    if (J < 1 || J > 6) die("xdens: J out of range");
    int B = 1 << (J + 1);
    printf("{\"mode\":\"xdens\",\"X\":%llu,\"J\":%d,\"signs\":{", X, J);
    for (int ci = 0; ci < 2; ci++) {
        int c = ci == 0 ? 1 : -1;
        long double step6 = 0, sh1_6 = 0, sh2_6 = 0, step_odd = 0, sh1_odd = 0;
        u64 n6 = 0, nodd = 0, v6 = 0;
        std::vector<u64> cnt((size_t)B * B, 0);
        for (u64 x = 1; x <= X; x += 2) {
            u64 t3 = 3 * x + (c > 0 ? 1 : -1);
            int v = __builtin_ctzll(t3);
            u64 y = t3 >> v;
            long double lx = logl((long double)x), ly = logl((long double)y);
            long double d1 = logl((long double)L_small(y, 1)) - logl((long double)L_small(x, 1));
            nodd++;
            step_odd += ly - lx;
            sh1_odd += d1;
            if (x % 3 == 0) continue;
            n6++;
            v6 += (u64)v;
            step6 += ly - lx;
            sh1_6 += d1;
            sh2_6 += logl((long double)L_small(y, 2)) - logl((long double)L_small(x, 2));
            int b5 = 0, b7 = 0;
            u64 z = x;
            for (int i = 0; i <= J; i++) {
                if (z % 5 == 0) b5 |= 1 << i;
                if (z % 7 == 0) b7 |= 1 << i;
                if (i < J) z = U_step(z, c);
            }
            cnt[(size_t)b5 * B + b7]++;
        }
        printf("%s\"%s\":{\"odd_x\":%llu,\"coprime_to_6\":%llu,"
               "\"mean_log_step_odd\":%.6Lf,\"mean_log_level1_odd\":%.6Lf,"
               "\"mean_log_step_coprime6\":%.6Lf,\"mean_log_level1_coprime6\":%.6Lf,"
               "\"mean_log_level2_coprime6\":%.6Lf,\"mean_halvings_coprime6\":%.6Lf,\"patterns\":",
               ci ? "," : "", c > 0 ? "+1" : "-1", nodd, n6, step_odd / nodd, sh1_odd / nodd, step6 / n6,
               sh1_6 / n6, sh2_6 / n6, (long double)v6 / n6);
        print_patterns(cnt, J);
        printf("}");
    }
    printf("}}\n");
    return 0;
}

static int mode_ndens(u64 N, int J) {
    if (N > PLIM) die("ndens: N beyond the sieve");
    if (J < 1 || J > 6) die("ndens: J out of range");
    int B = 1 << (J + 1);
    printf("{\"mode\":\"ndens\",\"N\":%llu,\"J\":%d,\"signs\":{", N, J);
    for (int ci = 0; ci < 2; ci++) {
        int c = ci == 0 ? 1 : -1;
        std::vector<u64> cnt((size_t)B * B, 0);
        u64 res4[4] = {0, 0, 0, 0}, res8[8], res5[5];
        memset(res8, 0, sizeof res8);
        memset(res5, 0, sizeof res5);
        for (u64 n = 1; n <= N; n++) {
            u64 x = 1, t = n;
            while (t > 1) { u64 p = SPF[t]; x = mul_checked(x, shift_prime_up(p, 2)); t /= p; }
            res4[x & 3]++;
            res8[x & 7]++;
            res5[x % 5]++;
            int b5 = 0, b7 = 0;
            u64 z = x;
            for (int i = 0; i <= J; i++) {
                if (z % 5 == 0) b5 |= 1 << i;
                if (z % 7 == 0) b7 |= 1 << i;
                if (i < J) z = U_step(z, c);
            }
            cnt[(size_t)b5 * B + b7]++;
        }
        printf("%s\"%s\":{\"starts\":%llu,\"S2_mod_4\":[%llu,%llu,%llu,%llu],\"S2_mod_8\":[", ci ? "," : "",
               c > 0 ? "+1" : "-1", N, res4[0], res4[1], res4[2], res4[3]);
        for (int i = 0; i < 8; i++) printf("%s%llu", i ? "," : "", res8[i]);
        printf("],\"S2_mod_5\":[");
        for (int i = 0; i < 5; i++) printf("%s%llu", i ? "," : "", res5[i]);
        printf("],\"patterns\":");
        print_patterns(cnt, J);
        printf("}");
    }
    printf("}}\n");
    return 0;
}

// ---------------------------------------------------------------- leave
static int mode_leave(u64 X) {
    printf("{\"mode\":\"leave\",\"X\":%llu,\"levels\":[", X);
    for (int k = 3; k <= 6; k++) {
        printf("%s{\"k\":%d", k > 3 ? "," : "", k);
        for (int ci = 0; ci < 2; ci++) {
            int c = ci == 0 ? 1 : -1;
            u64 in = 0, stay = 0;
            for (u64 x = 1; x <= X; x += 2) {
                bool ok = true;
                for (int i = 1; i < k; i++) if (x % PR[i] == 0) { ok = false; break; }
                if (!ok) continue;
                in++;
                u64 y = U_step(x, c);
                bool st = true;
                for (int i = 1; i < k; i++) if (y % PR[i] == 0) { st = false; break; }
                if (st) stay++;
            }
            printf(",\"%s\":[%llu,%llu]", c > 0 ? "+1" : "-1", in, stay);
        }
        printf("}");
    }
    printf("]}\n");
    return 0;
}

// ---------------------------------------------------------------- tower
// 1, P(1), P(P(1)), ... as far as the sieve reaches, and the Matula tree height of every
// n <= N compared with the number of tower terms in [2, n].
static int mode_tower(u64 N) {
    std::vector<u64> tw;
    tw.push_back(1);
    while (tw.back() <= PR.size()) tw.push_back(PR[tw.back() - 1]);
    std::vector<uint8_t> height(N + 1, 0);
    u64 equal = 0, viol = 0, maxgap = 0;
    size_t lev = 0;  // number of tower terms t with 2 <= t <= n
    for (u64 n = 2; n <= N; n++) {
        if (lev + 1 < tw.size() && tw[lev + 1] == n) lev++;
        uint8_t h;
        if (SPF[n] == n) h = (uint8_t)(1 + height[PIDX[n] + 1]);
        else h = std::max(height[SPF[n]], height[n / SPF[n]]);
        height[n] = h;
        if (h > lev) viol++;
        if (h == lev) equal++;
        if (lev - h > maxgap) maxgap = lev - h;
    }
    printf("{\"mode\":\"tower\",\"N\":%llu,\"tower\":[", N);
    for (size_t i = 0; i < tw.size(); i++) printf("%s%llu", i ? "," : "", tw[i]);
    printf("],\"height_exceeds_level\":%llu,\"height_equals_level\":%llu,\"largest_level_minus_height\":%llu}\n",
           viol, equal, maxgap);
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 2) die("usage: see the header of the source file");
    std::string mode = argv[1];
    auto num = [&](int i) -> u64 {
        if (argc <= i) die("missing argument");
        return strtoull(argv[i], nullptr, 10);
    };
    if (mode == "selftest") {
        build_sieve(2000000);
        return mode_selftest();
    }
    if (mode == "squares") {
        u64 X = num(3);
        build_sieve(std::max<u64>(X + 1000, 100000));
        return mode_squares((int)num(2), X, (int)num(4), argc > 5 ? argv[5] : nullptr);
    }
    if (mode == "drops") {
        u64 N = num(3);
        build_sieve(std::max<u64>(N + 1000, 20000000));
        return mode_drops((int)num(2), N);
    }
    if (mode == "xdens") {
        u64 X = num(2);
        build_sieve((3 * X + 1) / 2 + 1000);
        return mode_xdens(X, (int)num(3));
    }
    if (mode == "ndens") {
        u64 N = num(2);
        build_sieve(N + 1000);
        return mode_ndens(N, (int)num(3));
    }
    if (mode == "tower") {
        u64 N = num(2);
        build_sieve(std::max<u64>(N + 1000, 20000000));
        return mode_tower(N);
    }
    if (mode == "leave") {
        build_sieve(100000);
        return mode_leave(num(2));
    }
    die("unknown mode");
    return 2;
}
