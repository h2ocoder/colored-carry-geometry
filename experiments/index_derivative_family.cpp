// Helper for experiments/index_derivative_family.py (research/Index-derivative-family.md).
//
//   g++ -O2 -std=c++17 -o helper index_derivative_family.cpp
//   ./helper LIM < commands > json-lines
//
// P(n) is the n-th prime, pi(p) the index of the prime p, R(m) the product of the indices of the prime
// factors of m with multiplicity.  D_{a,b}(n) = R(a P(n) + b).
//
// The helper holds one table: a bitmap of the odd primes below LIM with a rank index, which gives pi(x) for
// every x < LIM and P(n) for every n <= pi(LIM-1).  R(m) is computed by trial division; the cofactor is
// looked up in the bitmap.  R(m) is "unresolved" exactly when m has a prime factor >= LIM.  D(n) is
// unresolved when n > pi(LIM-1) or R(a P(n) + b) is unresolved.  Nothing else is ever cut off.
//
// Commands, one per line on stdin; each prints one line of JSON on stdout:
//   table a b NT conv      fill f[n] = D(n), 1 <= n <= NT; conv = 1 forces D(1) = 1; prints drift statistics
//   drift a b N1 N2 step   drift statistics only, n = N1+step, N1+2 step, ... <= N2 (the table is discarded)
//   values n1 n2           the stored table values f[n1..n2]
//   census NS              functional graph of the current map on the starts 1..NS
//   model S|I NS seed0 k   k random maps (seeds seed0..seed0+k-1) for the current map, starts 1..NS
//   g2 N seed              the general-integer comparison of section 6
//   wgrid                  cumulative prime sums on a grid
//   fibre N delta1000 a1 b1 a2 b2 ...   fibre count of section 9 for several maps at once
//   fibre1 a b n delta1000 the admissible fibre members of one n, listed
//   shape a b k jmax       exact scan of one cofactor shape: all j <= jmax with a P(R(k) j) + b = k P(j)
//   lookup pi|prime v...   spot values
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <string>
#include <vector>
#include <sys/mman.h>

typedef uint64_t u64;
typedef uint32_t u32;
typedef int64_t i64;
typedef int32_t i32;

static u64 LIM;        // the bitmap covers the odd numbers below LIM (LIM even)
static u64 NBITS;      // LIM / 2; bit i stands for the number 2 i + 1
static u64 NWORDS;
static u64 *BM;
static u32 *CUM;       // CUM[j] = number of set bits before word 8 j
static u64 NPR;        // pi(LIM - 1)

static inline bool is_prime(u64 x) {            // x < LIM
    if (x < 2) return false;
    if (!(x & 1)) return x == 2;
    u64 i = x >> 1;
    return (BM[i >> 6] >> (i & 63)) & 1;
}
static inline u64 pi_of(u64 x) {                // pi(x), x < LIM
    if (x < 2) return 0;
    u64 i = (x - 1) >> 1;                        // bits 0..i are the odd numbers <= x
    u64 w = i >> 6, blk = w >> 3;
    u64 c = CUM[blk];
    for (u64 k = blk << 3; k < w; k++) c += __builtin_popcountll(BM[k]);
    u64 r = i & 63;
    c += __builtin_popcountll(r == 63 ? BM[w] : (BM[w] & ((1ULL << (r + 1)) - 1)));
    return c + 1;                                // the prime 2
}
static u64 prime_of(u64 n) {                    // P(n), 1 <= n <= NPR
    if (n == 1) return 2;
    u64 target = n - 1;                          // target-th set bit, 1-based
    u64 lo = 0, hi = NWORDS / 8;                 // largest block with CUM[blk] < target
    while (hi - lo > 1) {
        u64 mid = (lo + hi) >> 1;
        if (CUM[mid] < target) lo = mid; else hi = mid;
    }
    u64 c = CUM[lo];
    u64 w = lo << 3;
    for (;;) {
        u64 pc = __builtin_popcountll(BM[w]);
        if (c + pc >= target) break;
        c += pc; w++;
    }
    u64 word = BM[w];
    for (u64 k = target - c; k > 1; k--) word &= word - 1;
    return 2 * (w * 64 + __builtin_ctzll(word)) + 1;
}

static void build_sieve() {
    NBITS = LIM / 2;
    NWORDS = ((NBITS + 63) / 64 + 7) / 8 * 8;
    size_t bytes = NWORDS * 8;
    size_t al = 1 << 21;
    BM = (u64 *)aligned_alloc(al, (bytes + al - 1) / al * al);
    madvise(BM, (bytes + al - 1) / al * al, MADV_HUGEPAGE);
    u64 root = (u64)std::sqrt((double)LIM) + 2;
    std::vector<unsigned char> small(root + 1, 1);
    std::vector<u32> bp;
    for (u64 i = 3; i <= root; i += 2) if (small[i]) {
        bp.push_back((u32)i);
        for (u64 j = i * i; j <= root; j += 2 * i) small[j] = 0;
    }
    // pattern for 3, 5, 7, 11, 13: period 15015 bits, so 15015 words
    const u64 PER = 15015;
    std::vector<u64> pat(PER, 0);
    for (u64 i = 0; i < PER * 64; i++) {
        u64 x = 2 * i + 1;
        if (x % 3 && x % 5 && x % 7 && x % 11 && x % 13) pat[i >> 6] |= 1ULL << (i & 63);
    }
    std::vector<u64> nxt(bp.size());             // next bit index to clear, per base prime
    size_t first = 0;
    while (first < bp.size() && bp[first] <= 13) first++;
    for (size_t k = first; k < bp.size(); k++) nxt[k] = ((u64)bp[k] * bp[k] - 1) / 2;
    const u64 SEGW = 1 << 14;                    // words per segment: 2^20 bits
    for (u64 w0 = 0; w0 < NWORDS; w0 += SEGW) {
        u64 w1 = std::min(NWORDS, w0 + SEGW);
        u64 off = w0 % PER;
        for (u64 w = w0; w < w1; w++) { BM[w] = pat[off]; if (++off == PER) off = 0; }
        u64 b0 = w0 * 64, b1 = w1 * 64;
        for (size_t k = first; k < bp.size(); k++) {
            u64 j = nxt[k];
            if (j >= b1) { if ((u64)bp[k] * bp[k] / 2 >= b1) break; continue; }
            u64 q = bp[k];
            for (; j < b1; j += q) BM[j >> 6] &= ~(1ULL << (j & 63));
            nxt[k] = j;
        }
        (void)b0;
    }
    // the pattern removed 3, 5, 7, 11, 13 themselves; restore them and remove the number 1
    BM[0] &= ~1ULL;
    for (u64 x : {3, 5, 7, 11, 13}) BM[0] |= 1ULL << (x >> 1);
    // clear the bits at and beyond NBITS
    for (u64 i = NBITS; i < NWORDS * 64; i++) BM[i >> 6] &= ~(1ULL << (i & 63));
    CUM = (u32 *)malloc((NWORDS / 8 + 1) * sizeof(u32));
    u64 c = 0;
    for (u64 blk = 0; blk < NWORDS / 8; blk++) {
        CUM[blk] = (u32)c;
        for (int k = 0; k < 8; k++) c += __builtin_popcountll(BM[blk * 8 + k]);
    }
    CUM[NWORDS / 8] = (u32)c;
    NPR = c + 1;
}

// ---------------------------------------------------------------------------------------------
// trial division
// ---------------------------------------------------------------------------------------------
static std::vector<u32> TP;      // odd primes below TDLIM; TP[i] has index i + 2
static std::vector<u64> TINV, TLIMQ;
static const u64 TDLIM = 500000; // enough for m < 2.5e11

static void build_trial() {
    std::vector<unsigned char> s(TDLIM + 1, 1);
    for (u64 i = 3; i <= TDLIM; i += 2) if (s[i]) {
        TP.push_back((u32)i);
        for (u64 j = i * i; j <= TDLIM; j += 2 * i) s[j] = 0;
    }
    for (u32 q : TP) {
        u64 inv = q;                               // Newton iteration for the inverse modulo 2^64
        for (int k = 0; k < 6; k++) inv *= 2 - q * inv;
        TINV.push_back(inv);
        TLIMQ.push_back(~0ULL / q);
    }
}

struct Fact { int k; u64 q[24]; u64 idx[24]; };   // prime factors with multiplicity (2 excluded), q and pi(q)
static int V2;                                    // exponent of 2 found by the last call

// R(m) for m >= 1, or 0 when m has a prime factor >= LIM.  If fa != nullptr the odd prime factors are listed.
static u64 evalR(u64 m, Fact *fa) {
    V2 = __builtin_ctzll(m);
    m >>= V2;
    if (fa) fa->k = 0;
    if (m == 1) return 1;
    u64 r = 1;
    size_t i = 0, n = TP.size();
    const size_t SMALL = 16;
    bool checked = false;
    for (;; i++) {
        if (i == SMALL && !checked) {
            checked = true;
            if (m < LIM && is_prime(m)) break;
        }
        if (i >= n) { fprintf(stderr, "trial division table too short for %llu\n", (unsigned long long)m); exit(2); }
        u64 q = TP[i];
        if (q * q > m) break;
        u64 t = m * TINV[i];
        if (t <= TLIMQ[i]) {
            do {
                m = t; r *= i + 2;
                if (fa) { fa->q[fa->k] = q; fa->idx[fa->k] = i + 2; fa->k++; }
                t = m * TINV[i];
            } while (t <= TLIMQ[i]);
            if (m == 1) return r;
            if (i >= SMALL && m < LIM && is_prime(m)) break;
        }
    }
    // here m > 1 is prime
    if (m >= LIM) return 0;
    u64 ix = pi_of(m);
    if (fa) { fa->q[fa->k] = m; fa->idx[fa->k] = ix; fa->k++; }
    return r * ix;
}

static inline u64 splitmix(u64 x) {
    x += 0x9E3779B97F4A7C15ULL;
    x = (x ^ (x >> 30)) * 0xBF58476D1CE4E5B9ULL;
    x = (x ^ (x >> 27)) * 0x94D049BB133111EBULL;
    return x ^ (x >> 31);
}
static inline u64 hash3(u64 seed, u64 n, u64 ctr) {
    return splitmix(splitmix(splitmix(seed) ^ n) ^ (ctr * 0xD6E8FEB86659FD93ULL));
}
static inline double unit_pm(u64 h) {             // uniform in (-1, 1)
    return ((double)(h >> 11) + 0.5) * (2.0 / 9007199254740992.0) - 1.0;
}

// ---------------------------------------------------------------------------------------------
// the current map
// ---------------------------------------------------------------------------------------------
static i64 MA = 3, MB = 1;
static int CONV1 = 0;             // 1: D(1) = 1 regardless
static u64 NT = 0;                // table size
static std::vector<u32> F;        // F[n] = D(n) for n <= NT; 0 = unresolved
static std::vector<u32> PRT;      // PRT[n] = P(n) for n <= NPT
static u64 NPT = 0;

static void need_primes(u64 n) {
    if (n <= NPT) return;
    PRT.assign(n + 1, 0);
    PRT[1] = 2;
    u64 k = 1;
    for (u64 w = 0; w < NWORDS && k < n; w++) {
        u64 word = BM[w];
        while (word && k < n) {
            u64 x = 2 * (w * 64 + __builtin_ctzll(word)) + 1;
            PRT[++k] = (u32)x;
            word &= word - 1;
        }
    }
    NPT = n;
}

static inline u64 Pn(u64 n) { return n <= NPT ? PRT[n] : prime_of(n); }

// D(n) for the current map; 0 when unresolved
static u64 evalD(u64 n, Fact *fa = nullptr) {
    if (n > NPR) return 0;
    i64 m = MA * (i64)Pn(n) + MB;
    if (n == 1 && (CONV1 || m < 1)) { if (fa) fa->k = 0; V2 = 0; return 1; }
    return evalR((u64)m, fa);
}
static inline u64 mapD(u64 n) { return n <= NT ? F[n] : evalD(n); }

// ---------------------------------------------------------------------------------------------
// drift statistics
// ---------------------------------------------------------------------------------------------
static const int NDEC = 9;        // decade k holds 10^(k-1) < n <= 10^k, k = 1..8 (n >= 2)
static const double QB[] = {2, 3, 5, 7, 11, 1e2, 1e3, 1e4, 1e5, 1e6, 1e7, 1e8, 1e9, 1e10, 1e11};
static const int NQB = 14;        // bins [QB[i], QB[i+1])
static const double DELTA1 = 0.6931471805599453, DELTA2 = 0.09531017980432493;   // ln 2 and ln 1.1
struct Drift {
    u64 cnt[NDEC], up[NDEC], eq[NDEC], unres[NDEC], near1[NDEC], near2[NDEC];
    double sx[NDEC], sxx[NDEC], slm[NDEC], sL[NDEC], slnm[NDEC], slnm2[NDEC], e1[NDEC], e2[NDEC];
    double mass[NDEC][NQB], wsum[NDEC][NQB];
    u64 hist[NDEC][64];           // histogram of ln(D(n)/n) in bins of width 0.25 from -12 to 4
    void clear() { memset(this, 0, sizeof(*this)); }
};
static Drift DR;

static inline int decade_of(u64 n) {
    int k = 1; u64 t = 10;
    while (n > t) { t *= 10; k++; }
    return k;
}
static inline int qbin(double q) {
    int i = 0;
    while (i + 1 < NQB && q >= QB[i + 1]) i++;
    return i;
}
// n >= 2, d = D(n) (0 = unresolved), m = a P(n) + b with odd prime factors fa and v2 factors 2, p = P(n)
static void drift_add(u64 n, u64 d, const Fact &fa, int v2, u64 m, u64 p) {
    int k = decade_of(n);
    if (d == 0) { DR.unres[k]++; return; }
    double x = std::log((double)d / (double)n);
    double lnm = std::log((double)m);
    DR.cnt[k]++;
    DR.sx[k] += x; DR.sxx[k] += x * x;
    DR.slnm[k] += lnm; DR.slnm2[k] += lnm * lnm;
    DR.slm[k] += lnm - std::log((double)n);
    DR.sL[k] += lnm - std::log((double)d);
    if (d > n) DR.up[k]++;
    if (d == n) DR.eq[k]++;
    if (3 * d > n && d < 3 * n && d <= NPR) {
        // near-return weight of section 9: is M_n within the window of M_d ?
        double Md = (double)MA * (double)Pn(d) + (double)MB;
        if (Md >= 1) {
            double r = std::fabs(std::log((double)m / Md));
            double wgt = std::log((double)p) * (double)MA / Md;
            if (r <= DELTA1) { DR.near1[k]++; DR.e1[k] += wgt / (2.0 * std::sinh(DELTA1)); }
            if (r <= DELTA2) { DR.near2[k]++; DR.e2[k] += wgt / (2.0 * std::sinh(DELTA2)); }
        }
    }
    int hb = (int)std::floor((x + 12.0) * 4.0);
    if (hb < 0) hb = 0;
    if (hb > 63) hb = 63;
    DR.hist[k][hb]++;
    if (v2) { DR.mass[k][0] += v2 * 0.6931471805599453; DR.wsum[k][0] += v2 * 0.6931471805599453; }
    for (int j = 0; j < fa.k; j++) {
        double q = (double)fa.q[j];
        double lq = std::log(q), wq = lq - std::log((double)fa.idx[j]);
        int b = qbin(q);
        DR.mass[k][b] += lq; DR.wsum[k][b] += wq;
    }
}
// n >= 2 with D(n) > n although (a P(n) + b)/2 is not a prime: how many, and the last one (table command only)
static u64 UP_OTHER = 0, UP_OTHER_LAST = 0;
static void drift_print(const char *tag, u64 step) {
    printf("{\"cmd\":\"%s\",\"a\":%lld,\"b\":%lld,\"conv1\":%d,\"step\":%llu,\"up_other\":%llu,\"up_other_last\":%llu,"
           "\"decades\":[", tag, (long long)MA, (long long)MB,
           CONV1, (unsigned long long)step, (unsigned long long)UP_OTHER, (unsigned long long)UP_OTHER_LAST);
    bool firstd = true;
    for (int k = 1; k < NDEC; k++) {
        if (DR.cnt[k] + DR.unres[k] == 0) continue;
        printf("%s{\"k\":%d,\"cnt\":%llu,\"up\":%llu,\"eq\":%llu,\"unres\":%llu,\"near1\":%llu,\"near2\":%llu,"
               "\"sx\":%.12g,\"sxx\":%.12g,\"slm\":%.12g,\"sL\":%.12g,\"slnm\":%.12g,\"slnm2\":%.12g,\"e1\":%.12g,\"e2\":%.12g,\"mass\":[",
               firstd ? "" : ",", k, (unsigned long long)DR.cnt[k], (unsigned long long)DR.up[k],
               (unsigned long long)DR.eq[k], (unsigned long long)DR.unres[k], (unsigned long long)DR.near1[k],
               (unsigned long long)DR.near2[k], DR.sx[k], DR.sxx[k], DR.slm[k], DR.sL[k], DR.slnm[k], DR.slnm2[k],
               DR.e1[k], DR.e2[k]);
        firstd = false;
        for (int b = 0; b < NQB; b++) printf("%s%.12g", b ? "," : "", DR.mass[k][b]);
        printf("],\"wsum\":[");
        for (int b = 0; b < NQB; b++) printf("%s%.12g", b ? "," : "", DR.wsum[k][b]);
        printf("],\"hist\":[");
        for (int b = 0; b < 64; b++) printf("%s%llu", b ? "," : "", (unsigned long long)DR.hist[k][b]);
        printf("]}");
    }
    printf("]}\n");
    fflush(stdout);
}

static void cmd_table(i64 a, i64 b, u64 nt, int conv) {
    MA = a; MB = b; CONV1 = conv; NT = 0;
    need_primes(nt);
    F.assign(nt + 1, 0);
    DR.clear();
    UP_OTHER = UP_OTHER_LAST = 0;
    Fact fa;
    for (u64 n = 1; n <= nt; n++) {
        u64 d = evalD(n, &fa);
        if (d > 0xFFFFFFFFULL) { fprintf(stderr, "value does not fit\n"); exit(2); }
        F[n] = (u32)d;
        if (n >= 2) {
            u64 m = (u64)(a * (i64)PRT[n] + b);
            drift_add(n, d, fa, V2, m, PRT[n]);
            if (d > n && !((m & 1) == 0 && is_prime(m >> 1))) { UP_OTHER++; UP_OTHER_LAST = n; }
        }
    }
    NT = nt;
    drift_print("table", 1);
}
// drift statistics on n = n1 + step, n1 + 2 step, ... <= n2 (n >= 2); the stored table is discarded.
// The primes are read off the bitmap in order, so no prime table is needed.
static void cmd_drift(i64 a, i64 b, u64 n1, u64 n2, u64 step) {
    MA = a; MB = b; CONV1 = 0; NT = 0;
    DR.clear();
    UP_OTHER = UP_OTHER_LAST = 0;
    Fact fa;
    u64 target = n1 + step;
    while (target < 2) target += step;
    if (target <= n2 && target <= NPR) {
        u64 n = target;                               // start at P(target), an odd prime
        u64 i = prime_of(n) >> 1, w = i >> 6;
        u64 word = BM[w] & ~((1ULL << (i & 63)) - 1);
        for (;;) {
            while (!word) { if (++w >= NWORDS) goto done; word = BM[w]; }
            u64 q = 2 * (w * 64 + __builtin_ctzll(word)) + 1;   // q = P(n)
            word &= word - 1;
            if (n == target) {
                u64 m = (u64)(a * (i64)q + b);
                u64 d = evalR(m, &fa);
                drift_add(n, d, fa, V2, m, q);
                target += step;
                if (target > n2) break;
            }
            n++;
        }
    }
done:
    drift_print("drift", step);
}

// ---------------------------------------------------------------------------------------------
// functional graph
// ---------------------------------------------------------------------------------------------
static const i32 L_UNKNOWN = -1, L_UNRES = -2, L_INPROG = -3;

struct HashMemo {                 // nodes above the dense range
    std::vector<u32> key; std::vector<i32> lab; std::vector<u32> dist;
    u64 mask = 0, used = 0;
    void init(u64 cap) { key.assign(cap, 0); lab.assign(cap, L_UNKNOWN); dist.assign(cap, 0); mask = cap - 1; used = 0; }
    u64 slot(u32 k) const {
        u64 h = splitmix(k) & mask;
        while (key[h] != 0 && key[h] != k) h = (h + 1) & mask;
        return h;
    }
    void grow() {
        std::vector<u32> ok; std::vector<i32> ol; std::vector<u32> od;
        ok.swap(key); ol.swap(lab); od.swap(dist);
        init(ok.size() * 2);
        for (size_t i = 0; i < ok.size(); i++) if (ok[i]) {
            u64 h = slot(ok[i]); key[h] = ok[i]; lab[h] = ol[i]; dist[h] = od[i]; used++;
        }
    }
    u64 touch(u32 k) {            // slot of k, inserted when absent
        if (used * 5 > (mask + 1) * 3) grow();
        u64 h = slot(k);
        if (key[h] == 0) { key[h] = k; used++; }
        return h;
    }
};

struct Graph {
    u64 ND = 0;                   // dense range 1..ND
    std::vector<i32> lab; std::vector<u32> dist;
    HashMemo hm;
    std::vector<std::vector<u64>> cycles;
    u64 max_resolved = 0, max_any = 0, nodes_high = 0;
    void init(u64 nd) {
        ND = nd; lab.assign(nd + 1, L_UNKNOWN); dist.assign(nd + 1, 0);
        hm.init(1 << 12); cycles.clear(); max_resolved = max_any = nodes_high = 0;
    }
    template <class Fn> void run(u64 NS, Fn f) {
        std::vector<u64> path;
        for (u64 s = 1; s <= NS; s++) {
            if (lab[s] != L_UNKNOWN) continue;
            path.clear();
            u64 cur = s;
            i32 res; u32 base = 0;
            for (;;) {
                i32 *pl; u32 *pd;
                if (cur <= ND) { pl = &lab[cur]; pd = &dist[cur]; }
                else { u64 h = hm.touch((u32)cur); pl = &hm.lab[h]; pd = &hm.dist[h]; }
                if (*pl == L_UNKNOWN) {
                    *pl = L_INPROG; *pd = (u32)path.size();
                    path.push_back(cur);
                    if (cur > ND) nodes_high++;
                    if (cur > max_any) max_any = cur;
                    u64 nx = f(cur);
                    if (nx == 0) { res = L_UNRES; break; }
                    if (nx > 0xFFFFFFFFULL) { res = L_UNRES; break; }   // beyond every table
                    cur = nx;
                } else if (*pl == L_INPROG) {
                    u32 pos = *pd;
                    std::vector<u64> cyc(path.begin() + pos, path.end());
                    res = (i32)cycles.size();
                    for (u64 x : cyc) setnode(x, res, 0);
                    cycles.push_back(cyc);
                    path.resize(pos);
                    base = 0;
                    break;
                } else { res = *pl; base = *pd; break; }
            }
            for (size_t i = path.size(); i-- > 0;) {
                base++;
                setnode(path[i], res, res == L_UNRES ? 0 : base);
                if (res != L_UNRES && path[i] > max_resolved) max_resolved = path[i];
            }
            if (res >= 0) for (u64 x : cycles[res]) if (x > max_resolved) max_resolved = x;
        }
    }
    void setnode(u64 x, i32 l, u32 d) {
        if (x <= ND) { lab[x] = l; dist[x] = d; }
        else { u64 h = hm.touch((u32)x); hm.lab[h] = l; hm.dist[h] = d; }
    }
};

struct Summary {
    size_t ncyc; u64 unres, least_unres, longest, longest_start, resolved;
    double mean_trans, smax, entropy;
    u64 npoints, nfixed;
};

// prints the cycles (sorted by least member) and returns the summary
static Summary graph_report(Graph &g, u64 NS, bool full) {
    size_t nc = g.cycles.size();
    std::vector<u64> basin(nc, 0), maxt(nc, 0), maxs(nc, 0);
    u64 unres = 0, least = 0; double st = 0;
    for (u64 s = 1; s <= NS; s++) {
        i32 l = g.lab[s];
        if (l == L_UNRES) { unres++; if (!least) least = s; continue; }
        basin[l]++; st += g.dist[s];
        if (g.dist[s] > maxt[l] || maxs[l] == 0) { maxt[l] = g.dist[s]; maxs[l] = s; }
    }
    std::vector<size_t> ord(nc);
    for (size_t i = 0; i < nc; i++) ord[i] = i;
    std::vector<u64> mn(nc);
    for (size_t i = 0; i < nc; i++) mn[i] = *std::min_element(g.cycles[i].begin(), g.cycles[i].end());
    std::sort(ord.begin(), ord.end(), [&](size_t x, size_t y) { return mn[x] < mn[y]; });
    Summary S;
    S.ncyc = 0; S.unres = unres; S.least_unres = least; S.resolved = NS - unres;
    S.longest = 0; S.longest_start = 0; S.npoints = 0; S.nfixed = 0;
    S.mean_trans = S.resolved ? st / (double)S.resolved : 0;
    S.smax = 0; S.entropy = 0;
    for (size_t i = 0; i < nc; i++) {
        if (basin[i] == 0) continue;               // a cycle met only by unresolved... cannot happen; kept for safety
        S.ncyc++;
        S.npoints += g.cycles[i].size();
        if (g.cycles[i].size() == 1) S.nfixed++;
        double sh = (double)basin[i] / (double)S.resolved;
        if (sh > S.smax) S.smax = sh;
        S.entropy -= sh * std::log2(sh);
        if (maxt[i] > S.longest || (maxt[i] == S.longest && maxs[i] < S.longest_start)) { S.longest = maxt[i]; S.longest_start = maxs[i]; }
    }
    if (full) {
        printf("\"cycles\":[");
        bool firstc = true;
        for (size_t oi = 0; oi < nc; oi++) {
            size_t i = ord[oi];
            if (basin[i] == 0) continue;
            const std::vector<u64> &c = g.cycles[i];
            size_t at = std::min_element(c.begin(), c.end()) - c.begin();
            printf("%s{\"len\":%zu,\"min\":%llu,\"max\":%llu,\"basin\":%llu,\"longest\":%llu,\"longest_start\":%llu,\"members\":[",
                   firstc ? "" : ",", c.size(), (unsigned long long)mn[i],
                   (unsigned long long)*std::max_element(c.begin(), c.end()),
                   (unsigned long long)basin[i], (unsigned long long)maxt[i], (unsigned long long)maxs[i]);
            firstc = false;
            size_t show = std::min<size_t>(c.size(), 60);
            for (size_t j = 0; j < show; j++) printf("%s%llu", j ? "," : "", (unsigned long long)c[(at + j) % c.size()]);
            printf("]}");
        }
        printf("],");
    }
    return S;
}
static void summary_print(const Summary &S, const Graph &g) {
    printf("\"ncyc\":%zu,\"unres\":%llu,\"least_unres\":%llu,\"resolved\":%llu,\"longest\":%llu,\"longest_start\":%llu,"
           "\"mean_trans\":%.9g,\"smax\":%.9g,\"entropy\":%.9g,\"npoints\":%llu,\"nfixed\":%llu,"
           "\"max_resolved\":%llu,\"max_any\":%llu,\"nodes_high\":%llu",
           S.ncyc, (unsigned long long)S.unres, (unsigned long long)S.least_unres, (unsigned long long)S.resolved,
           (unsigned long long)S.longest, (unsigned long long)S.longest_start, S.mean_trans, S.smax, S.entropy,
           (unsigned long long)S.npoints, (unsigned long long)S.nfixed,
           (unsigned long long)g.max_resolved, (unsigned long long)g.max_any, (unsigned long long)g.nodes_high);
}

static Graph G;

static void cmd_census(u64 NS) {
    if (NS > NT) { fprintf(stderr, "census beyond the table\n"); exit(2); }
    G.init(NT);
    G.run(NS, [](u64 n) { return mapD(n); });
    printf("{\"cmd\":\"census\",\"a\":%lld,\"b\":%lld,\"conv1\":%d,\"NS\":%llu,", (long long)MA, (long long)MB, CONV1,
           (unsigned long long)NS);
    Summary S = graph_report(G, NS, true);
    summary_print(S, G);
    printf("}\n");
    fflush(stdout);
}

// random models -------------------------------------------------------------------------------
static inline bool rough13(u64 y) {
    if (y < 2) return false;
    if (y == 2 || y == 3 || y == 5 || y == 7 || y == 11 || y == 13) return true;
    return (y & 1) && y % 3 && y % 5 && y % 7 && y % 11 && y % 13;
}
static void cmd_model(char kind, u64 NS, u64 seed0, u64 k) {
    printf("{\"cmd\":\"model\",\"kind\":\"%c\",\"a\":%lld,\"b\":%lld,\"NS\":%llu,\"seed0\":%llu,\"runs\":[", kind,
           (long long)MA, (long long)MB, (unsigned long long)NS, (unsigned long long)seed0);
    for (u64 s = 0; s < k; s++) {
        u64 seed = seed0 + s;
        G.init(NS);
        double sx = 0; u64 cnt = 0, up = 0;
        auto fS = [&](u64 n) -> u64 {
            double u = unit_pm(hash3(seed, n, 0));
            u64 np = (u64)std::floor((double)n * std::exp2(0.5 * u) + 0.5);
            if (np < 1) np = 1;
            u64 d = mapD(np);
            if (d && n >= 2 && n <= NS) { sx += std::log((double)d / (double)n); cnt++; if (d > n) up++; }
            return d;
        };
        auto fI = [&](u64 n) -> u64 {
            if (n > NPR) return 0;
            double p = (double)Pn(n);
            u64 y = 0;
            for (u64 c = 0;; c++) {
                double u = unit_pm(hash3(seed, n, c));
                y = (u64)std::floor(p * std::exp2(0.5 * u) + 0.5);
                if (rough13(y)) break;
            }
            i64 m = MA * (i64)y + MB;
            u64 d = m < 1 ? 1 : evalR((u64)m, nullptr);
            if (d && n >= 2 && n <= NS) { sx += std::log((double)d / (double)n); cnt++; if (d > n) up++; }
            return d;
        };
        if (kind == 'S') G.run(NS, fS); else G.run(NS, fI);
        printf("%s{\"seed\":%llu,", s ? "," : "", (unsigned long long)seed);
        Summary S = graph_report(G, NS, false);
        summary_print(S, G);
        // least members of the cycles, for the record
        std::vector<u64> mins;
        for (auto &c : G.cycles) mins.push_back(*std::min_element(c.begin(), c.end()));
        std::sort(mins.begin(), mins.end());
        printf(",\"mean_x\":%.9g,\"share_up\":%.9g,\"cycle_min\":[", cnt ? sx / (double)cnt : 0.0, cnt ? (double)up / (double)cnt : 0.0);
        for (size_t j = 0; j < mins.size(); j++) printf("%s%llu", j ? "," : "", (unsigned long long)mins[j]);
        printf("]}");
    }
    printf("]}\n");
    fflush(stdout);
}

// ---------------------------------------------------------------------------------------------
// section 6: the same step from a general odd integer
// ---------------------------------------------------------------------------------------------
static void cmd_g2(u64 N, u64 seed) {
    need_primes(N);
    double sp[NDEC] = {0}, sm[NDEC] = {0}, sLx[NDEC] = {0}, sLp[NDEC] = {0}, sLm[NDEC] = {0}, slx[NDEC] = {0}, swp[NDEC] = {0};
    double spp[NDEC] = {0}, smm[NDEC] = {0};
    u64 cnt[NDEC] = {0};
    for (u64 n = 2; n <= N; n++) {
        double u = unit_pm(hash3(seed, n, 0));
        double t = (double)PRT[n] * std::exp2(0.5 * u);
        u64 x = 2 * (u64)std::floor(t / 2) + 1;
        u64 rx = evalR(x, nullptr), rp = evalR(3 * x + 1, nullptr), rm = evalR(3 * x - 1, nullptr);
        int k = decade_of(n);
        double lx = std::log((double)x);
        double ap = std::log((double)rp / (2.0 * (double)rx)), am = std::log((double)rm / (2.0 * (double)rx));
        cnt[k]++; sp[k] += ap; sm[k] += am; spp[k] += ap * ap; smm[k] += am * am;
        sLx[k] += lx - std::log((double)rx);
        sLp[k] += std::log((double)(3 * x + 1)) - std::log((double)rp);
        sLm[k] += std::log((double)(3 * x - 1)) - std::log((double)rm);
        slx[k] += lx;
        swp[k] += std::log((double)PRT[n] / (double)n);
    }
    printf("{\"cmd\":\"g2\",\"N\":%llu,\"seed\":%llu,\"decades\":[", (unsigned long long)N, (unsigned long long)seed);
    for (int k = 1; k < NDEC; k++)
        printf("%s{\"k\":%d,\"cnt\":%llu,\"s_plus\":%.12g,\"s_minus\":%.12g,\"ss_plus\":%.12g,\"ss_minus\":%.12g,"
               "\"sLx\":%.12g,\"sL_plus\":%.12g,\"sL_minus\":%.12g,\"slnx\":%.12g,\"swp\":%.12g}",
               k > 1 ? "," : "", k, (unsigned long long)cnt[k], sp[k], sm[k], spp[k], smm[k], sLx[k], sLp[k], sLm[k], slx[k], swp[k]);
    printf("]}\n");
    fflush(stdout);
}

// ---------------------------------------------------------------------------------------------
// prime sums on a grid: S1(z) = sum_{q <= z} w(q) q/(q-1)^2, S2(z) = sum ln q * q/(q-1)^2, S3 = sum w(q)/(q-1),
// S4 = sum ln q/(q-1), over all primes q <= z, z = 2^(j/8)
// ---------------------------------------------------------------------------------------------
static void cmd_wgrid() {
    printf("{\"cmd\":\"wgrid\",\"grid\":[");
    double s1 = 0, s2 = 0, s3 = 0, s4 = 0;
    u64 idx = 0;
    int j = 8;                                    // first grid point z = 2
    bool firstp = true;
    auto emit_upto = [&](double q) {              // emit the grid points below q
        while (std::exp2(j / 8.0) < q) {
            printf("%s[%d,%llu,%.15g,%.15g,%.15g,%.15g]", firstp ? "" : ",", j, (unsigned long long)idx, s1, s2, s3, s4);
            firstp = false; j++;
        }
    };
    auto add = [&](double q, double cnt, double ixmid) {
        double lq = std::log(q), w = lq - std::log(ixmid), d = q / ((q - 1) * (q - 1));
        s1 += cnt * w * d; s2 += cnt * lq * d; s3 += cnt * w / (q - 1); s4 += cnt * lq / (q - 1);
    };
    emit_upto(2); add(2, 1, 1); idx = 1;
    const u64 EXACT = 1ULL << 24;                 // primes below 2^24 one by one
    u64 w = 0;
    for (; w * 128 < EXACT; w++) {
        u64 word = BM[w];
        while (word) {
            u64 q = 2 * (w * 64 + __builtin_ctzll(word)) + 1;
            emit_upto((double)q);
            idx++; add((double)q, 1, (double)idx);
            word &= word - 1;
        }
    }
    // beyond: blocks of 64 words (8192 numbers), each entered at its midpoint with the mean index; a block
    // that holds a grid point is done prime by prime, so the grid values of the index are exact
    for (; w < NWORDS; w += 64) {
        double qlo = (double)(w * 128), qhi = qlo + 8192.0;
        if (std::exp2(j / 8.0) < qhi) {
            for (u64 k = w; k < w + 64 && k < NWORDS; k++) {
                u64 word = BM[k];
                while (word) {
                    u64 q = 2 * (k * 64 + __builtin_ctzll(word)) + 1;
                    emit_upto((double)q);
                    idx++; add((double)q, 1, (double)idx);
                    word &= word - 1;
                }
            }
            continue;
        }
        u64 c = 0;
        for (u64 k = w; k < w + 64 && k < NWORDS; k++) c += __builtin_popcountll(BM[k]);
        if (c) add(qlo + 4096.0, (double)c, (double)idx + 0.5 * (double)(c + 1));
        idx += c;
    }
    printf("%s[%d,%llu,%.15g,%.15g,%.15g,%.15g]", firstp ? "" : ",", -1, (unsigned long long)idx, s1, s2, s3, s4);
    printf("],\"top\":%llu}\n", (unsigned long long)LIM);
    fflush(stdout);
}

// ---------------------------------------------------------------------------------------------
// section 9: fibre count.  For every n <= N list the factorisations n = d_1 ... d_r, 2 <= d_1 <= ... <= d_r,
// and the fibre members m' = 2^k P(d_1) ... P(d_r).  For the map (a, b) count those with
// |ln(m' / (a P(n) + b))| <= delta that are admissible: m' = b (mod a), gcd(m', b) = 1, and m' even exactly
// when a b is odd.  Weight kappa(m') * a / (M_n * 2 sinh(delta)) (section 9).
// ---------------------------------------------------------------------------------------------
static std::vector<u32> SPF;      // smallest prime factor, for the divisor lists
static void need_spf(u64 n) {
    if (SPF.size() > n) return;
    SPF.assign(n + 1, 0);
    for (u64 i = 2; i <= n; i++) if (SPF[i] == 0) for (u64 j = i; j <= n; j += i) if (SPF[j] == 0) SPF[j] = (u32)i;
}
static const double C2TWIN = 0.6601618158468696;
static bool small_prime(u64 q) { if (q < 2) return false; for (u64 r = 2; r * r <= q; r++) if (q % r == 0) return false; return true; }
struct FibreMap {
    i64 a, b; u64 babs; bool even_needed; double base;   // base = [2 if a odd] * C2 * prod_{odd q | a} (q-1)^2/(q(q-2))
    std::vector<u64> bprimes;                             // odd primes dividing b and not a
    double sum[NDEC]; u64 mem[NDEC];
    u64 Mn; double lo, hi, norm;                          // per n
};
static std::vector<FibreMap> FM;
static std::vector<u64> FSTACK;                           // the primes P(d_i) chosen so far
static double FHI;                                        // the largest window end over the maps, per n
static u64 FNFACT[NDEC];
static int FDEC;
static bool FDETAIL = false;

static double kappa_of(const FibreMap &c) {
    double k = c.base;
    u64 seen[40]; int ns = 0;
    auto use = [&](u64 q) {
        if (q == 2 || (u64)c.a % q == 0) return;
        for (int i = 0; i < ns; i++) if (seen[i] == q) return;
        seen[ns++] = q;
        k *= (double)(q - 1) / (double)(q - 2);
    };
    for (u64 q : FSTACK) use(q);
    for (u64 q : c.bprimes) use(q);
    return k;
}
static void fibre_leaf(u64 y) {
    FNFACT[FDEC]++;
    for (FibreMap &c : FM) {
        if ((double)y > c.hi) continue;
        for (int k = c.even_needed ? 1 : 0; k < 40; k++) {
            double mp = (double)y * (double)(1ULL << k);
            if (mp > c.hi) break;
            if (mp >= c.lo) {
                u64 m = y << k;
                i64 br = ((c.b % c.a) + c.a) % c.a;
                if ((i64)(m % (u64)c.a) == br && std::__gcd(m, c.babs) == 1) {
                    double kap = kappa_of(c);
                    c.mem[FDEC]++;
                    c.sum[FDEC] += kap * c.norm;
                    if (FDETAIL) {
                        printf("{\"m\":%llu,\"kappa\":%.6g,\"primes\":[", (unsigned long long)m, kap);
                        for (size_t i = 0; i < FSTACK.size(); i++) printf("%s%llu", i ? "," : "", (unsigned long long)FSTACK[i]);
                        printf("]},");
                    }
                }
            }
            if (!c.even_needed) break;
        }
    }
}
static void fibre_rec(u64 rest, u64 dmin, u64 y) {
    if (rest == 1) { fibre_leaf(y); return; }
    u64 pr[16]; int ex[16]; int np = 0;
    for (u64 t = rest; t > 1;) { u64 p = SPF[t]; int e = 0; while (t % p == 0) { t /= p; e++; } pr[np] = p; ex[np] = e; np++; }
    u64 divs[1024]; int nd = 1; divs[0] = 1;
    for (int i = 0; i < np; i++) {
        int cur = nd; u64 pw = 1;
        for (int e = 1; e <= ex[i]; e++) { pw *= pr[i]; for (int j = 0; j < cur; j++) divs[nd++] = divs[j] * pw; }
    }
    for (int i = 0; i < nd; i++) {
        u64 d = divs[i];
        if (d < dmin || d < 2) continue;
        if (d != rest && d * d > rest) continue;       // the factors are taken in non-decreasing order
        double ny = (double)y * (double)PRT[d];
        if (ny > FHI) continue;                        // every member is at least y P(d)
        FSTACK.push_back(PRT[d]);
        fibre_rec(rest / d, d, (u64)ny);
        FSTACK.pop_back();
    }
}
static void fibre_setup(const std::vector<std::pair<i64, i64>> &maps) {
    FM.clear();
    for (auto &ab : maps) {
        FibreMap c; memset(c.sum, 0, sizeof c.sum); memset(c.mem, 0, sizeof c.mem);
        c.a = ab.first; c.b = ab.second; c.babs = (u64)(c.b < 0 ? -c.b : c.b);
        c.even_needed = (c.a & 1) && (c.b & 1);
        c.base = ((c.a & 1) ? 2.0 : 1.0) * C2TWIN;
        for (u64 q = 3; q <= (u64)c.a; q += 2) if ((u64)c.a % q == 0 && small_prime(q)) c.base *= (double)((q - 1) * (q - 1)) / (double)(q * (q - 2));
        for (u64 q = 3; q <= c.babs; q += 2) if (c.babs % q == 0 && small_prime(q) && (u64)c.a % q) c.bprimes.push_back(q);
        FM.push_back(c);
    }
}
static void fibre_n(u64 n, double delta) {
    FHI = 0;
    for (FibreMap &c : FM) {
        i64 Mn = c.a * (i64)PRT[n] + c.b;
        if (Mn < 1) { c.hi = -1; c.lo = 0; continue; }
        c.Mn = (u64)Mn; c.lo = (double)Mn * std::exp(-delta); c.hi = (double)Mn * std::exp(delta);
        c.norm = (double)c.a / ((double)Mn * 2.0 * std::sinh(delta));
        if (c.hi > FHI) FHI = c.hi;
    }
    FDEC = decade_of(n);
    FSTACK.clear();
    fibre_rec(n, 2, 1);
}
static void cmd_fibre(u64 N, double delta, const std::vector<std::pair<i64, i64>> &maps) {
    need_primes(N); need_spf(N);
    fibre_setup(maps);
    memset(FNFACT, 0, sizeof FNFACT);
    for (u64 n = 2; n <= N; n++) fibre_n(n, delta);
    printf("{\"cmd\":\"fibre\",\"N\":%llu,\"delta\":%.9g,\"factorisations\":[", (unsigned long long)N, delta);
    for (int k = 1; k < NDEC; k++) printf("%s%llu", k > 1 ? "," : "", (unsigned long long)FNFACT[k]);
    printf("],\"maps\":[");
    for (size_t i = 0; i < FM.size(); i++) {
        printf("%s{\"a\":%lld,\"b\":%lld,\"expected\":[", i ? "," : "", (long long)FM[i].a, (long long)FM[i].b);
        for (int k = 1; k < NDEC; k++) printf("%s%.9g", k > 1 ? "," : "", FM[i].sum[k]);
        printf("],\"members\":[");
        for (int k = 1; k < NDEC; k++) printf("%s%llu", k > 1 ? "," : "", (unsigned long long)FM[i].mem[k]);
        printf("]}");
    }
    printf("]}\n");
    fflush(stdout);
}
// the admissible fibre members of one n in the window, listed
static void cmd_fibre1(i64 a, i64 b, u64 n, double delta) {
    need_primes(n); need_spf(n);
    fibre_setup({{a, b}});
    memset(FNFACT, 0, sizeof FNFACT);
    printf("{\"cmd\":\"fibre1\",\"a\":%lld,\"b\":%lld,\"n\":%llu,\"delta\":%.9g,\"list\":[", (long long)a, (long long)b,
           (unsigned long long)n, delta);
    FDETAIL = true; fibre_n(n, delta); FDETAIL = false;
    int k = decade_of(n);
    printf("{}],\"M\":%llu,\"members\":%llu,\"expected\":%.9g,\"factorisations\":%llu}\n", (unsigned long long)FM[0].Mn,
           (unsigned long long)FM[0].mem[k], FM[0].sum[k], (unsigned long long)FNFACT[k]);
    fflush(stdout);
}

// exact scan of one cofactor shape: j with a P(rho j) + b = k P(j), rho = R(k); also the sign changes of
// pi((k P(j) - b)/a) - rho j, sampled
static void cmd_shape(i64 a, i64 b, u64 k, u64 jmax) {
    u64 rho = evalR(k, nullptr);
    printf("{\"cmd\":\"shape\",\"a\":%lld,\"b\":%lld,\"k\":%llu,\"rho\":%llu,\"jmax\":%llu,\"hits\":[", (long long)a, (long long)b,
           (unsigned long long)k, (unsigned long long)rho, (unsigned long long)jmax);
    bool first = true, stop = false;
    u64 jlim = jmax;
    if (rho * jlim > NPR) jlim = NPR / rho;
    u64 j = 0, nprime = 0, scanned = 0;
    i64 first_pos = 0, last_neg = 0;
    auto visit = [&](u64 q) {
        j++;
        i64 num = (i64)k * (i64)q - b;
        if (num <= 0) return;
        if ((u64)num / (u64)a >= LIM) { stop = true; return; }
        scanned = j;
        u64 tfl = (u64)num / (u64)a;                 // floor((k q - b)/a)
        i64 diff = (i64)pi_of(tfl) - (i64)(rho * j);
        if (diff > 0 && !first_pos) first_pos = (i64)j;
        if (diff < 0) last_neg = (i64)j;
        if (num % a == 0 && is_prime(tfl)) {
            nprime++;
            if (diff == 0) { printf("%s%llu", first ? "" : ",", (unsigned long long)(rho * j)); first = false; }
        }
    };
    if (jlim >= 1) visit(2);
    for (u64 w = 0; w < NWORDS && j < jlim && !stop; w++) {
        u64 word = BM[w];
        while (word && j < jlim && !stop) {
            visit(2 * (w * 64 + __builtin_ctzll(word)) + 1);
            word &= word - 1;
        }
    }
    printf("],\"scanned_j\":%llu,\"t_prime\":%llu,\"first_j_with_pi_above\":%lld,\"last_j_with_pi_below\":%lld}\n",
           (unsigned long long)scanned, (unsigned long long)nprime, (long long)first_pos, (long long)last_neg);
    fflush(stdout);
}

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "usage: helper LIM < commands\n"); return 1; }
    LIM = strtoull(argv[1], nullptr, 10);
    LIM &= ~1ULL;
    build_sieve();
    build_trial();
    printf("{\"cmd\":\"init\",\"LIM\":%llu,\"NPR\":%llu,\"trial_primes\":%zu}\n", (unsigned long long)LIM,
           (unsigned long long)NPR, TP.size());
    fflush(stdout);
    char line[4096];
    while (fgets(line, sizeof line, stdin)) {
        char cmd[64];
        if (sscanf(line, "%63s", cmd) != 1) continue;
        std::string c = cmd;
        if (c == "table") {
            long long a, b; unsigned long long nt; int conv;
            sscanf(line, "%*s %lld %lld %llu %d", &a, &b, &nt, &conv);
            cmd_table(a, b, nt, conv);
        } else if (c == "drift") {
            long long a, b; unsigned long long n1, n2, st;
            sscanf(line, "%*s %lld %lld %llu %llu %llu", &a, &b, &n1, &n2, &st);
            cmd_drift(a, b, n1, n2, st);
        } else if (c == "values") {
            unsigned long long n1, n2;
            sscanf(line, "%*s %llu %llu", &n1, &n2);
            printf("{\"cmd\":\"values\",\"n1\":%llu,\"v\":[", n1);
            for (u64 n = n1; n <= n2; n++) printf("%s%u", n > n1 ? "," : "", F[n]);
            printf("]}\n"); fflush(stdout);
        } else if (c == "census") {
            unsigned long long ns; sscanf(line, "%*s %llu", &ns);
            cmd_census(ns);
        } else if (c == "model") {
            char kind; unsigned long long ns, s0, k;
            sscanf(line, "%*s %c %llu %llu %llu", &kind, &ns, &s0, &k);
            cmd_model(kind, ns, s0, k);
        } else if (c == "g2") {
            unsigned long long n, s; sscanf(line, "%*s %llu %llu", &n, &s);
            cmd_g2(n, s);
        } else if (c == "wgrid") {
            cmd_wgrid();
        } else if (c == "fibre") {
            unsigned long long n; int d1000; int off = 0;
            sscanf(line, "%*s %llu %d%n", &n, &d1000, &off);
            std::vector<std::pair<i64, i64>> maps;
            const char *p = line + off; long long a, b; int used;
            while (sscanf(p, "%lld %lld%n", &a, &b, &used) == 2) { p += used; maps.push_back({a, b}); }
            cmd_fibre(n, d1000 / 1000.0, maps);
        } else if (c == "fibre1") {
            long long a, b; unsigned long long n; int d1000;
            sscanf(line, "%*s %lld %lld %llu %d", &a, &b, &n, &d1000);
            cmd_fibre1(a, b, n, d1000 / 1000.0);
        } else if (c == "shape") {
            long long a, b; unsigned long long k, jmax;
            sscanf(line, "%*s %lld %lld %llu %llu", &a, &b, &k, &jmax);
            cmd_shape(a, b, k, jmax);
        } else if (c == "lookup") {
            char what[16]; int off = 0;
            sscanf(line, "%*s %15s%n", what, &off);
            printf("{\"cmd\":\"lookup\",\"what\":\"%s\",\"v\":[", what);
            const char *p = line + off; bool first = true;
            unsigned long long v; int used;
            while (sscanf(p, "%llu%n", &v, &used) == 1) {
                p += used;
                u64 r = std::string(what) == "pi" ? pi_of(v) : (std::string(what) == "prime" ? prime_of(v) : evalR(v, nullptr));
                printf("%s%llu", first ? "" : ",", (unsigned long long)r); first = false;
            }
            printf("]}\n"); fflush(stdout);
        } else {
            fprintf(stderr, "unknown command %s\n", cmd); return 2;
        }
    }
    return 0;
}
