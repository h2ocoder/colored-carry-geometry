// Census helper for research/Index-derivative-census.md.
//
// Compiled and driven by experiments/index_derivative_census.py:
//     g++ -O2 -std=c++17 -o helper index_derivative_census.cpp
//     helper N=<n> N2=<n> X1=<x> [NS=<n>] [X2MAX=<x>] [VIN=<v>] [DUMP=<n>] [DUMP2=<n>] [T2PI=<x>] [SIGNS=<1|2|3>]
// It writes one JSON object to stdout and progress lines to stderr.  One thread.
//     N      the starts 1..N of DT_c are followed to their cycles
//     NS     DT_c(n) is tabulated for n <= NS (default N); for N < n <= NS only the statistics by decade
//     N2     the starts 1..N2 of D2T_c are followed to their cycles (0: none)
//     X1     the prime bitmap covers [0, X1]; needed: X1 >= (3 P(K) + 1)/2, K = max(NS, P(N2))
//     X2MAX  no prime above X2MAX is ever used; a start that would need one is counted as unresolved
//     VIN    in-degrees are counted for the values v <= VIN
//     DUMP   a hash of DT_c(n), 2 <= n <= DUMP, is printed; DUMP2 the same for D2T_c(n), 1 <= n <= DUMP2
//     T2PI   pi(T2PI) is computed through tier 2 and printed
//     SIGNS  1: c = +1 only, 2: c = -1 only, 3: both (default)
//
// Notation.  P(k) is the k-th prime, P(1) = 2, and pi its inverse.  R(m) is the product of the
// indices of the prime factors of m with multiplicity (R(2) = 1, R(3) = 2).  For c = +1, -1 and
// n >= 2,  DT_c(n) = R(3 P(n) + c),  DT_c(1) = 1,  and  D2T_c(n) = R(R(3 P(P(n)) + c)).
//
// What it does.
//   1. Tier 1: a bitmap of the primes below X1 on the wheel modulo 30 (8 bits per 30 integers),
//      with a count in front of every 512 bits.  pi(x) and P(k) are exact table lookups there.
//   2. Tier 2: above X1 the same sieve runs on demand and keeps only the number of primes before
//      every block of 122 880 integers.  pi(x) and P(k) are then found by sieving one block again.
//      Primality above X1 is decided by Miller-Rabin (a failed round proves compositeness) followed,
//      for the survivors, by trial division by every prime up to the square root.  Nothing above X1
//      rests on a probabilistic test or on an analytic bound.
//   3. Stream: the primes p = P(n) are visited in order.  (3p+c)/2 is factored by a sieve over the
//      residue classes p = -c/3 (mod q), so DT_c(n) is computed for every n <= NS.
//   4. Census: every start n <= N is followed until it meets a smaller, already resolved start or
//      closes a cycle.  Values above the start are evaluated on demand, so no orbit is cut: a start
//      is counted as unresolved only if a value needs a prime above X2MAX.
//   5. The same for D2T_c with starts n <= N2, using the primes P(P(n)) met by the stream.
#include <algorithm>
#include <array>
#include <cinttypes>
#include <cstdarg>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <map>
#include <set>
#include <string>
#include <vector>
#include <sys/mman.h>
#include <time.h>

#if defined(__x86_64__)
#pragma GCC target("popcnt")
#endif

typedef uint64_t u64;
typedef uint32_t u32;
typedef uint16_t u16;
typedef uint8_t u8;
typedef unsigned __int128 u128;

static void die(const char* msg) {
    fprintf(stderr, "FATAL: %s\n", msg);
    exit(2);
}
static double now() {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + 1e-9 * ts.tv_nsec;
}
static double T0;
static void logmsg(const char* fmt, ...) __attribute__((format(printf, 1, 2)));
static void logmsg(const char* fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    fprintf(stderr, "[helper %7.1fs] ", now() - T0);
    vfprintf(stderr, fmt, ap);
    fprintf(stderr, "\n");
    va_end(ap);
}
static inline int popc(u64 x) { return __builtin_popcountll(x); }
static inline int ctz(u64 x) { return __builtin_ctzll(x); }
static void* bigalloc(u64 bytes) {
    void* p = mmap(nullptr, bytes, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    if (p == MAP_FAILED) die("mmap failed");
#ifdef MADV_HUGEPAGE
    madvise(p, bytes, MADV_HUGEPAGE);
#endif
    return p;
}

// ------------------------------------------------------------------------------------------
// Wheel modulo 30 and small primes
// ------------------------------------------------------------------------------------------
static const u32 RES[8] = {1, 7, 11, 13, 17, 19, 23, 29};
static u8 BITOF[30];   // bit index of a residue, 255 if the residue is not prime to 30
static u8 LEMASK[30];  // bits whose residue is <= r

static std::vector<u32> SP;     // all primes up to about sqrt(X2MAX)
static std::vector<u64> SPINV;  // inverse of the odd prime modulo 2^64
static std::vector<u64> SPLIM;  // floor((2^64-1)/p)
static std::vector<double> SPREC;
static u64 X2MAX;               // no prime above this is ever looked up
static bool g_overflow = false; // set when a lookup would need a prime above X2MAX

static void init_small(u64 lim) {
    for (int r = 0; r < 30; r++) BITOF[r] = 255;
    for (int t = 0; t < 8; t++) BITOF[RES[t]] = t;
    for (int r = 0; r < 30; r++) {
        u8 m = 0;
        for (int t = 0; t < 8; t++)
            if ((int)RES[t] <= r) m |= 1u << t;
        LEMASK[r] = m;
    }
    std::vector<u8> s(lim + 1, 1);
    s[0] = s[1] = 0;
    for (u64 i = 2; i * i <= lim; i++)
        if (s[i])
            for (u64 j = i * i; j <= lim; j += i) s[j] = 0;
    for (u64 i = 2; i <= lim; i++)
        if (s[i]) SP.push_back((u32)i);
    SPINV.resize(SP.size());
    SPLIM.resize(SP.size());
    SPREC.resize(SP.size());
    for (size_t i = 0; i < SP.size(); i++) {
        u64 p = SP[i];
        u64 inv = p;  // correct to 3 bits for odd p
        for (int k = 0; k < 6; k++) inv *= 2 - p * inv;
        SPINV[i] = inv;
        SPLIM[i] = ~0ULL / p;
        SPREC[i] = 1.0 / (double)p;
    }
}

// ------------------------------------------------------------------------------------------
// The sieve: bytes of the wheel in increasing order, one segment at a time
// ------------------------------------------------------------------------------------------
static const u64 SEGB = 1u << 18;  // bytes per sieve segment (7 864 320 integers)
static const u64 PATLEN = 17017;   // 7*11*13*17 bytes is one period of the pattern of those primes

struct Sieve {
    std::vector<u64> pos;  // next byte of each of the 8 tracks of a prime
    std::vector<u8> msk;
    size_t i0 = 0;         // index in SP of 19
    std::vector<u8> pat;
    u64 cur = 0;           // next byte to be sieved
    void init() {
        while (SP[i0] < 19) i0++;
        size_t n = SP.size() - i0;
        pos.resize(8 * n);
        msk.resize(8 * n);
        for (size_t i = i0; i < SP.size(); i++) {
            u64 p = SP[i];
            for (int t = 0; t < 8; t++) {
                u64 k0 = p + ((RES[t] + 30 - p % 30) % 30);  // least k >= p with k = RES[t] mod 30
                u64 m0 = p * k0;
                pos[8 * (i - i0) + t] = m0 / 30;
                msk[8 * (i - i0) + t] = (u8)~(1u << BITOF[m0 % 30]);
            }
        }
        pat.assign(PATLEN, 0xFF);
        for (u64 b = 0; b < PATLEN; b++)
            for (int t = 0; t < 8; t++) {
                u64 x = 30 * b + RES[t];
                if (x % 7 == 0 || x % 11 == 0 || x % 13 == 0 || x % 17 == 0) pat[b] &= (u8)~(1u << t);
            }
    }
    // Sieve the bytes [cur, cur + n) into seg.
    void run(u8* seg, u64 n) {
        u64 off = cur % PATLEN, done = 0;
        while (done < n) {
            u64 take = std::min(n - done, PATLEN - off);
            memcpy(seg + done, pat.data() + off, take);
            done += take;
            off = 0;
        }
        if (cur == 0) {
            seg[0] &= (u8)~1u;         // 1 is not prime
            seg[0] |= 2 | 4 | 8 | 16;  // 7, 11, 13, 17 are
        }
        const u64 end = cur + n, maxnum = 30 * end;
        const u64 base = cur;
        for (size_t i = i0; i < SP.size(); i++) {
            const u64 p = SP[i];
            if (p * p >= maxnum) break;
            u64* ps = &pos[8 * (i - i0)];
            const u8* ms = &msk[8 * (i - i0)];
            for (int t = 0; t < 8; t++) {
                u64 q = ps[t];
                if (q < end) {
                    const u8 m = ms[t];
                    do {
                        seg[q - base] &= m;
                        q += p;
                    } while (q < end);
                    ps[t] = q;
                }
            }
        }
        cur = end;
    }
};
static Sieve SV;

// ------------------------------------------------------------------------------------------
// Tier 1: the bitmap below X1
// ------------------------------------------------------------------------------------------
static u8* BM;
static u64* W;       // the same memory as 64-bit little-endian words
static u64 NB1;      // bytes
static u64 X1E;      // 30*NB1 - 1, the last integer covered
static u64 NBLK;     // 64-byte blocks
static u64* CUM;     // set bits before each block
static u64 PI1;      // pi(X1E)
static std::vector<u32> SAMP;
static const int SAMPSH = 12;
static u64 t2_run;      // tier 2: set bits before byte SV.cur

static void build_tier1(u64 X1) {
    NB1 = (X1 / 30 + 1 + SEGB - 1) / SEGB * SEGB;
    X1E = 30 * NB1 - 1;
    BM = (u8*)bigalloc(NB1);
    W = (u64*)BM;
    for (u64 off = 0; off < NB1; off += SEGB) SV.run(BM + off, SEGB);
    NBLK = NB1 / 64;
    CUM = (u64*)bigalloc((NBLK + 1) * 8);
    u64 run = 0;
    for (u64 b = 0; b < NBLK; b++) {
        CUM[b] = run;
        const u64* w = W + 8 * b;
        run += popc(w[0]) + popc(w[1]) + popc(w[2]) + popc(w[3]) + popc(w[4]) + popc(w[5]) + popc(w[6]) + popc(w[7]);
    }
    CUM[NBLK] = run;
    PI1 = run + 3;
    t2_run = run;   // tier 2 continues the count
    SAMP.assign((run >> SAMPSH) + 2, (u32)(NBLK - 1));
    for (u64 b = 0; b < NBLK; b++) {
        u64 a = CUM[b], e = CUM[b + 1];  // ordinals a+1 .. e lie in block b
        if (e == a) continue;
        for (u64 j = (a + ((1u << SAMPSH) - 1)) >> SAMPSH; (j << SAMPSH) + 1 <= e; j++) SAMP[j] = (u32)b;
    }
}
static inline bool isprime1(u64 x) {
    if (x < 7) return x == 2 || x == 3 || x == 5;
    u64 byte = x / 30;
    u8 b = BITOF[x - byte * 30];
    return b != 255 && ((BM[byte] >> b) & 1);
}
// pi(x) for x <= X1E
static inline u64 rank1(u64 x) {
    if (x < 7) return x >= 5 ? 3 : x >= 3 ? 2 : x >= 2 ? 1 : 0;
    u64 byte = x / 30;
    u32 r = (u32)(x - byte * 30);
    u64 wi = byte >> 3;
    u32 sh = (u32)(byte & 7) * 8;
    u64 w = W[wi] & (((u64)LEMASK[r] << sh) | ((1ULL << sh) - 1));
    u64 blk = wi >> 3;
    u64 c = CUM[blk];
    for (u64 i = blk << 3; i < wi; i++) c += popc(W[i]);
    return c + popc(w) + 3;
}
static inline void prefetch_rank1(u64 x) {
    u64 byte = x / 30;
    __builtin_prefetch(BM + (byte & ~63ULL));
    __builtin_prefetch(&CUM[byte >> 6]);
}
// P(k) for 1 <= k <= PI1
static u64 select1(u64 k) {
    if (k <= 3) return k == 1 ? 2 : k == 2 ? 3 : 5;
    u64 t = k - 3;
    u64 j = (t - 1) >> SAMPSH;
    u64 lo = SAMP[j], hi = (j + 1 < SAMP.size()) ? SAMP[j + 1] : NBLK - 1;
    while (lo < hi) {  // largest block with CUM[block] < t
        u64 mid = (lo + hi + 1) >> 1;
        if (CUM[mid] < t) lo = mid;
        else hi = mid - 1;
    }
    u64 r = t - CUM[lo];
    for (u64 wi = lo << 3;; wi++) {
        u64 w = W[wi];
        u64 c = popc(w);
        if (r <= c) {
            for (u64 i = 1; i < r; i++) w &= w - 1;
            int b = ctz(w);
            return 30 * (wi * 8 + b / 8) + RES[b % 8];
        }
        r -= c;
    }
}
// Iterates the primes of tier 1 in increasing order, starting after 5.
struct PIter {
    u64 wi = 0, cur = 0;
    bool started = false;
    u64 next() {
        if (!started) {
            cur = W[0];
            started = true;
        }
        while (cur == 0) {
            wi++;
            if (wi * 8 >= NB1) return 0;
            cur = W[wi];
        }
        int b = ctz(cur);
        cur &= cur - 1;
        return 30 * (wi * 8 + b / 8) + RES[b % 8];
    }
};

// ------------------------------------------------------------------------------------------
// Tier 2: block counts above X1, one block sieved again per lookup
// ------------------------------------------------------------------------------------------
static const u64 TB = 4096;  // bytes per block: 122 880 integers
static std::vector<u64> CUM2;  // set bits before block j; block j starts at byte NB1 + j*TB
static std::vector<u8> t2buf;
static u64 t2_local_sieves = 0, t2_segments = 0;

static bool t2_extend_one() {
    if (30 * (SV.cur + SEGB) > X2MAX) {
        g_overflow = true;
        return false;
    }
    if (t2buf.empty()) t2buf.resize(SEGB);
    SV.run(t2buf.data(), SEGB);
    t2_segments++;
    for (u64 o = 0; o < SEGB; o += TB) {
        CUM2.push_back(t2_run);
        u64 c = 0;
        for (u64 i = 0; i < TB; i += 8) {
            u64 w;
            memcpy(&w, t2buf.data() + o + i, 8);
            c += popc(w);
        }
        t2_run += c;
    }
    return true;
}
static inline u64 cum2(u64 j) { return j < CUM2.size() ? CUM2[j] : t2_run; }
// make sure block j is counted, that is CUM2 holds j and j+1 is available through cum2
static bool t2_need_block(u64 j) {
    while (CUM2.size() <= j)
        if (!t2_extend_one()) return false;
    return true;
}
static const int LBCN = 64;
struct LocalBlock {
    u64 j = ~0ULL;
    u8 b[TB];
};
static LocalBlock* LBC;
static void sieve_local(u64 j, u8* buf) {
    t2_local_sieves++;
    const u64 b0 = NB1 + j * TB;
    const u64 lo = 30 * b0, hi = lo + 30 * TB;
    u64 off = b0 % PATLEN, done = 0;
    while (done < TB) {
        u64 take = std::min(TB - done, PATLEN - off);
        memcpy(buf + done, SV.pat.data() + off, take);
        done += take;
        off = 0;
    }
    const double dlo = (double)lo;
    for (size_t i = SV.i0; i < SP.size(); i++) {
        const u64 p = SP[i];
        if (p * p >= hi) break;
        u64 m = (u64)(dlo * SPREC[i]) * p;  // a multiple of p near lo
        while (m < lo) m += p;
        while (m >= lo + p) m -= p;
        if (!(m & 1)) m += p;  // odd multiples only
        for (; m < hi; m += 2 * p) {
            u32 o = (u32)(m - lo);
            u32 by = o / 30;
            u8 b = BITOF[o - by * 30];
            if (b != 255) buf[by] &= (u8)~(1u << b);
        }
    }
}
static const u8* local_block(u64 j) {
    LocalBlock& s = LBC[j % LBCN];
    if (s.j != j) {
        sieve_local(j, s.b);
        s.j = j;
    }
    return s.b;
}
// pi(x) for x > X1E; 0 on overflow
static u64 rank2(u64 x) {
    u64 byte = x / 30;
    u32 r = (u32)(x - byte * 30);
    u64 j = (byte - NB1) / TB;
    if (!t2_need_block(j)) return 0;
    const u8* b = local_block(j);
    u64 inb = byte - NB1 - j * TB;
    u64 c = 0;
    u64 i = 0;
    for (; i + 8 <= inb; i += 8) {
        u64 w;
        memcpy(&w, b + i, 8);
        c += popc(w);
    }
    for (; i < inb; i++) c += popc(b[i]);
    c += popc(b[inb] & LEMASK[r]);
    return cum2(j) + c + 3;
}
// an upper bound for pi(x), x > X1E, that needs no local sieve: pi at the end of the block of x
static u64 rank2_upper(u64 x) {
    u64 j = (x / 30 - NB1) / TB;
    if (!t2_need_block(j)) return 0;
    return cum2(j + 1) + 3;
}
// P(k) for k > PI1; 0 on overflow
static u64 select2(u64 k) {
    u64 t = k - 3;
    while (t2_run < t)
        if (!t2_extend_one()) return 0;
    u64 lo = 0, hi = CUM2.size() - 1;
    while (lo < hi) {  // largest block with CUM2[block] < t
        u64 mid = (lo + hi + 1) >> 1;
        if (CUM2[mid] < t) lo = mid;
        else hi = mid - 1;
    }
    const u8* b = local_block(lo);
    u64 r = t - CUM2[lo];
    for (u64 i = 0; i < TB; i += 8) {
        u64 w;
        memcpy(&w, b + i, 8);
        u64 c = popc(w);
        if (r <= c) {
            for (u64 q = 1; q < r; q++) w &= w - 1;
            int bit = ctz(w);
            return 30 * (NB1 + lo * TB + i + bit / 8) + RES[bit % 8];
        }
        r -= c;
    }
    die("select2: block count mismatch");
    return 0;
}
static u64 g_rank2_calls = 0, g_select2_calls = 0;
static inline u64 rank_any(u64 x) {
    if (x <= X1E) return rank1(x);
    g_rank2_calls++;
    return rank2(x);
}
static inline u64 select_any(u64 k) {
    if (k <= PI1) return select1(k);
    g_select2_calls++;
    return select2(k);
}

// ------------------------------------------------------------------------------------------
// Arithmetic modulo an odd number, primality above X1, factoring
// ------------------------------------------------------------------------------------------
struct Mont {
    u64 n, ninv, r1, r2;
    explicit Mont(u64 n_) : n(n_) {
        ninv = n;
        for (int i = 0; i < 6; i++) ninv *= 2 - n * ninv;
        r1 = (0 - n) % n;                // 2^64 mod n
        r2 = (u64)((u128)r1 * r1 % n);   // 2^128 mod n
    }
    inline u64 redc(u128 t) const {
        u64 m = (u64)t * ninv;
        u64 hi = (u64)(t >> 64);
        u64 mh = (u64)(((u128)m * n) >> 64);
        return hi >= mh ? hi - mh : hi - mh + n;
    }
    inline u64 mul(u64 a, u64 b) const { return redc((u128)a * b); }
    inline u64 to(u64 a) const { return mul(a % n, r2); }
    inline u64 add(u64 a, u64 b) const {
        u64 s = a + b;
        return s >= n ? s - n : s;
    }
};
static u64 g_big_prime_tests = 0, g_big_prime_proofs = 0;
// Exact primality for X1E < x <= X2MAX.
static bool isprime_big(u64 x) {
    g_big_prime_tests++;
    if (x > X2MAX) {
        g_overflow = true;
        return false;
    }
    if (!(x & 1)) return false;
    for (size_t i = 1; i < 60; i++)
        if (x * SPINV[i] <= SPLIM[i]) return false;  // x is far above these primes
    Mont M(x);
    u64 d = x - 1;
    int s = ctz(d);
    d >>= s;
    const u64 one = M.r1, mone = x - M.r1;
    static const u64 bases[7] = {2, 3, 5, 7, 11, 13, 17};
    for (u64 a : bases) {
        u64 b = M.to(a), y = one;
        for (u64 e = d; e; e >>= 1) {
            if (e & 1) y = M.mul(y, b);
            b = M.mul(b, b);
        }
        if (y == one || y == mone) continue;
        bool comp = true;
        for (int i = 1; i < s; i++) {
            y = M.mul(y, y);
            if (y == mone) {
                comp = false;
                break;
            }
        }
        if (comp) return false;  // a witness: x is composite
    }
    // a strong probable prime to seven bases: now prove it by trial division
    g_big_prime_proofs++;
    for (size_t i = 60; i < SP.size(); i++) {
        u64 p = SP[i];
        if (p * p > x) return true;
        if (x * SPINV[i] <= SPLIM[i]) return false;
    }
    die("isprime_big: prime table too short");
    return false;
}
static inline bool isprime_any(u64 x) { return x <= X1E ? isprime1(x) : isprime_big(x); }

static u64 gcd64(u64 a, u64 b) {  // b odd
    if (a == 0) return b;
    a >>= ctz(a);
    while (a != b) {
        if (a > b) {
            a -= b;
            a >>= ctz(a);
        } else {
            b -= a;
            b >>= ctz(b);
        }
    }
    return a;
}
static u64 g_rho_calls = 0;
// A proper factor of an odd composite n: Pollard's rho with Brent's cycle finding.  Deterministic.
// Whatever it returns is checked to divide n by the way it is computed (a gcd with n).
static u64 rho(u64 n) {
    g_rho_calls++;
    Mont M(n);
    for (u64 cc = 1;; cc++) {
        const u64 c = M.to(cc);
        u64 y = M.to(2), x = y, q = M.r1, g = 1;
        u64 its = 0, pow2 = 1, batch = 16;
        for (;;) {
            const u64 x0 = x, y0 = y, pow0 = pow2, its0 = its;
            for (u64 i = 0; i < batch; i++) {
                y = M.add(M.mul(y, y), c);
                its++;
                q = M.mul(q, x > y ? x - y : y - x);
                if (its == pow2) {
                    x = y;
                    pow2 <<= 1;
                }
            }
            g = gcd64(q, n);
            if (g != 1) {
                if (g == n) {  // several factors met in one batch: repeat it one step at a time
                    x = x0;
                    y = y0;
                    pow2 = pow0;
                    its = its0;
                    for (;;) {
                        y = M.add(M.mul(y, y), c);
                        its++;
                        g = gcd64(x > y ? x - y : y - x, n);
                        if (g != 1) break;
                        if (its == pow2) {
                            x = y;
                            pow2 <<= 1;
                        }
                    }
                }
                break;
            }
            if (batch < 128) batch *= 2;
        }
        if (g != n) return g;
    }
}
static const size_t NTD = 97;   // trial primes 2 .. 509
static const u64 TDB2 = 521ULL * 521ULL;
static void split(u64 u, u64* f, int& k) {
    if (u < TDB2 || isprime_any(u)) {
        f[k++] = u;
        return;
    }
    if (g_overflow) return;
    u64 d = rho(u);
    split(d, f, k);
    split(u / d, f, k);
}
// Prime factors of u >= 1 with multiplicity (in no particular order); returns their number.
// *small receives the product of the indices of the factors below 521 and *nbig the number of
// factors from 521 on, which are stored first in f.
static int factor(u64 u, u64* f, u64* small = nullptr, int* nbig = nullptr) {
    u64 fs[64];
    int ks = 0;
    u64 r = 1;
    while (!(u & 1)) {
        fs[ks++] = 2;
        u >>= 1;
    }
    for (size_t i = 1; i < NTD; i++) {
        while (u * SPINV[i] <= SPLIM[i]) {
            fs[ks++] = SP[i];
            r *= i + 1;
            u *= SPINV[i];
        }
    }
    int k = 0;
    if (u > 1) split(u, f, k);
    if (nbig) *nbig = k;
    if (small) *small = r;
    for (int i = 0; i < ks; i++) f[k++] = fs[i];
    return k;
}
// R(u); 0 on overflow
static u64 Rfun(u64 u) {
    u64 f[64], r;
    int nb;
    factor(u, f, &r, &nb);
    if (g_overflow) return 0;
    for (int i = 0; i < nb; i++) {
        u64 a = rank_any(f[i]);
        if (a == 0) return 0;
        r *= a;
    }
    return r;
}
// R(u) together with the largest prime factor of u (1 if u = 1)
static u64 Rfun_big(u64 u, u64& big) {
    u64 f[64], r;
    int nb;
    int nf = factor(u, f, &r, &nb);
    big = nf ? *std::max_element(f, f + nf) : 1;
    if (g_overflow) return 0;
    for (int i = 0; i < nb; i++) {
        u64 a = rank_any(f[i]);
        if (a == 0) return 0;
        r *= a;
    }
    return r;
}

// ------------------------------------------------------------------------------------------
// Census bookkeeping, shared by DT and D2T
// ------------------------------------------------------------------------------------------
static const u64 SMALL = 1000;   // the entry threshold
static const int NDEC = 12;      // decade buckets: bucket k holds 10^(k-1) < n <= 10^k, bucket 0 holds n = 1
static const int MAXCYC = 64;
static const u16 UNRES = 65535;
static const int NCODE = SMALL + 1 + MAXCYC;

struct Exc {
    int kind = 0;               // 0: reached w < n after `steps` steps; 1: closed a cycle; 2: unresolved
    u64 w = 0;
    u32 steps = 0;
    u32 j = 0;                  // kind 1: steps from n to the first cycle member met
    std::vector<u64> cyc;       // kind 1: the cycle, as values, in orbit order
    u64 maxkey = 0;             // largest key above the start on the excursion (a prime for DT, a value for D2T)
};
struct Cycle {
    u64 mn;
    std::vector<u64> mem;       // orbit order, starting at the least member
    u64 found_from;
};
struct Census {
    u64 N = 0;
    u8* st = nullptr;           // 3 bytes per start: entry code (16 bits) and transient (8 bits)
    std::vector<Cycle> cyc;
    std::set<u64> members;
    u64 nextMem = ~0ULL;       // least cycle member not yet passed by the starts
    u16 basinSmall[SMALL + 1];
    u64 cntEntry[NDEC][NCODE];
    u64 histTrans[NDEC][256];
    u64 maxTr[NDEC][MAXCYC], maxTrStart[NDEC][MAXCYC];
    u64 maxKey[NDEC], maxKeyStart[NDEC];          // largest key met by an excursion
    u64 ratV[NDEC], ratN[NDEC];                   // largest (orbit maximum)/(start)
    u64 unresolved = 0, unresolvedMin = 0;
    u64 excursions = 0, excSteps = 0;
    int dec = 0;
    u64 decTop = 1;
    void init(u64 N_) {
        N = N_;
        if (!st) st = (u8*)bigalloc(3 * (N + 1));
        else memset(st, 0, 3 * (N + 1));
        cyc.clear();
        members.clear();
        nextMem = ~0ULL;
        memset(basinSmall, 0, sizeof basinSmall);
        memset(cntEntry, 0, sizeof cntEntry);
        memset(histTrans, 0, sizeof histTrans);
        memset(maxTr, 0, sizeof maxTr);
        memset(maxTrStart, 0, sizeof maxTrStart);
        memset(maxKey, 0, sizeof maxKey);
        memset(maxKeyStart, 0, sizeof maxKeyStart);
        memset(ratV, 0, sizeof ratV);
        memset(ratN, 0, sizeof ratN);
        unresolved = unresolvedMin = excursions = excSteps = 0;
        dec = 0;
        decTop = 1;
    }
    inline u16 code(u64 n) const { return (u16)(st[3 * n] | (st[3 * n + 1] << 8)); }
    inline u8 trans(u64 n) const { return st[3 * n + 2]; }
    inline void set(u64 n, u16 c, u8 t) {
        st[3 * n] = (u8)c;
        st[3 * n + 1] = (u8)(c >> 8);
        st[3 * n + 2] = t;
    }
    inline void prefetch(u64 n) const { __builtin_prefetch(st + 3 * n); }
    int cycle_id(const std::vector<u64>& vals, u64 from) {
        size_t a = std::min_element(vals.begin(), vals.end()) - vals.begin();
        u64 mn = vals[a];
        for (size_t i = 0; i < cyc.size(); i++)
            if (cyc[i].mn == mn) return (int)i;
        if ((int)cyc.size() >= MAXCYC) die("too many cycles");
        Cycle c;
        c.mn = mn;
        c.found_from = from;
        for (size_t i = 0; i < vals.size(); i++) c.mem.push_back(vals[(a + i) % vals.size()]);
        cyc.push_back(c);
        for (u64 v : vals) members.insert(v);
        return (int)cyc.size() - 1;
    }
    // starts arrive in increasing order, and a new cycle has no member below the start that found it
    inline bool is_member(u64 n) {
        if (n < nextMem) return false;
        auto itn = members.upper_bound(n);
        bool hit = members.count(n) > 0;
        nextMem = itn == members.end() ? ~0ULL : *itn;
        return hit;
    }
    inline int basin_of_code(u16 c) const { return c <= SMALL ? basinSmall[c] : (int)c - (int)(SMALL + 1); }
    // Record start n.  If d < n the excursion is not used.  maxval is the exact largest value of the
    // excursion when the caller could supply it cheaply, else 0.
    void add_drop(u64 n, u64 d) {  // DT(n) = d < n
        bump(n);
        u16 cw = code(d);
        if (cw == UNRES) {
            mark_unresolved(n);
            return;
        }
        bool mem = is_member(n);
        u32 tr = mem ? 0 : 1u + trans(d);
        finish(n, n <= SMALL ? (u16)n : (d <= SMALL ? (u16)d : cw), tr, basin_of_code(d <= SMALL ? (u16)d : cw));
    }
    void add_exc(u64 n, const Exc& e) {  // DT(n) >= n
        bump(n);
        excursions++;
        if (e.kind == 2) {
            mark_unresolved(n);
            return;
        }
        if (e.kind == 1) {
            int id = cycle_id(e.cyc, n);
            bool mem = members.count(n) > 0;
            {
                auto itn = members.upper_bound(n);
                nextMem = itn == members.end() ? ~0ULL : *itn;
            }
            finish(n, n <= SMALL ? (u16)n : (u16)(SMALL + 1 + id), mem ? 0 : e.j, id);
            return;
        }
        u16 cw = code(e.w);
        if (cw == UNRES) {
            mark_unresolved(n);
            return;
        }
        bool mem = is_member(n);
        u32 tr = mem ? 0 : e.steps + trans(e.w);
        u16 c = e.w <= SMALL ? (u16)e.w : cw;
        finish(n, n <= SMALL ? (u16)n : c, tr, basin_of_code(c));
    }
    inline void bump(u64 n) {
        while (n > decTop) {
            dec++;
            decTop *= 10;
        }
    }
    void mark_unresolved(u64 n) {
        if (unresolved == 0) unresolvedMin = n;
        unresolved++;
        set(n, UNRES, 255);
    }
    inline void finish(u64 n, u16 c, u32 tr, int basin) {
        if (tr >= 255) die("transient does not fit one byte");
        if (n <= SMALL) basinSmall[n] = (u16)basin;
        set(n, c, (u8)tr);
        cntEntry[dec][c]++;
        histTrans[dec][tr]++;
        if (tr > maxTr[dec][basin] || maxTrStart[dec][basin] == 0) {
            maxTr[dec][basin] = tr;
            maxTrStart[dec][basin] = n;
        }
    }
    inline void note_key(u64 n, u64 key) {
        if (key > maxKey[dec]) {
            maxKey[dec] = key;
            maxKeyStart[dec] = n;
        }
    }
    inline bool ratio_beats(u64 n, u64 v) const {  // v/n > record of this decade
        return ratN[dec] == 0 || (u128)v * ratN[dec] > (u128)ratV[dec] * n;
    }
    inline void note_ratio(u64 n, u64 v) {
        if (ratio_beats(n, v)) {
            ratV[dec] = v;
            ratN[dec] = n;
        }
    }
};

// ------------------------------------------------------------------------------------------
// Excursions of DT_c above a start, evaluated on demand
// ------------------------------------------------------------------------------------------
static u64 g_dt_evals = 0;
static const size_t MAXPATH = 4000;
// The orbit of n = pi(p0) is followed while it stays at or above n.  Along a run of prime values of
// (3q+c)/2 only the primes are needed, not their indices.
static void dt_excursion(u64 n, u64 p0, int c, Exc& e, u64 u0) {
    // u0 = (3 p0 + c)/2 when the caller knows that it is prime, else 0
    static std::vector<u64> pp;
    pp.clear();
    pp.push_back(p0);
    u64 maxp = p0;
    e.kind = 0;
    e.w = 0;
    e.steps = 0;
    e.j = 0;
    e.cyc.clear();
    u32 step = 1;
    if (u0) {
        pp.push_back(u0);
        maxp = u0;
        step = 2;
    }
    for (;; step++) {
        g_dt_evals++;
        const u64 q = pp.back();
        const u64 u = (3 * q + c) >> 1;
        u64 nxt = 0;
        if (u > X2MAX) g_overflow = true;
        else {
            u64 f[64], r;
            int nb;
            int k = factor(u, f, &r, &nb);
            if (!g_overflow) {
                if (k == 1) nxt = u;                       // u is prime: the value rises to pi(u)
                else if (r == 1 && nb == 1) nxt = f[0];    // u = 2^a b with b >= 521 prime: the value is pi(b)
                else {
                    for (int i = 0; i < nb && r; i++) r *= rank_any(f[i]);
                    if (r && !g_overflow) {
                        if (r < n) {
                            e.w = r;
                            e.steps = step;
                            e.maxkey = maxp;
                            return;
                        }
                        nxt = (r == n) ? p0 : select_any(r);
                    }
                }
            }
        }
        if (g_overflow || nxt == 0 || pp.size() >= MAXPATH) {
            g_overflow = false;
            e.kind = 2;
            e.maxkey = maxp;
            return;
        }
        if (nxt < p0) {
            e.w = rank1(nxt);
            e.steps = step;
            e.maxkey = maxp;
            return;
        }
        for (size_t j = 0; j < pp.size(); j++)
            if (pp[j] == nxt) {  // the orbit closes on pp[j]
                e.kind = 1;
                e.j = (u32)j;
                for (size_t i = j; i < pp.size(); i++) {
                    u64 v = rank_any(pp[i]);
                    if (v == 0) {
                        g_overflow = false;
                        e.kind = 2;
                        return;
                    }
                    e.cyc.push_back(v);
                }
                e.maxkey = maxp;
                return;
            }
        pp.push_back(nxt);
        if (nxt > maxp) maxp = nxt;
    }
}
// DT_c(v) for a single value, by lookup; 0 on overflow
static u64 dt_eval(u64 v, int c) {
    if (v == 1) return 1;
    u64 p = select_any(v);
    if (p == 0) return 0;
    return Rfun((3 * p + c) >> 1);
}
// D2T_c(v) by lookup; 0 on overflow
static u64 g_d2_evals = 0;
static u64 d2_eval(u64 v, int c) {
    g_d2_evals++;
    u64 p1 = select_any(v);
    if (p1 == 0) return 0;
    u64 p2 = select_any(p1);
    if (p2 == 0) return 0;
    u64 d = Rfun((3 * p2 + c) >> 1);
    if (d == 0) return 0;
    return Rfun(d);
}
static void d2_excursion(u64 n, u64 d, int c, Exc& e) {
    static std::vector<u64> vv;
    vv.clear();
    vv.push_back(n);
    u64 mx = n;
    e.kind = 0;
    e.w = 0;
    e.steps = 0;
    e.j = 0;
    e.cyc.clear();
    u64 v = d;
    for (u32 step = 1;; step++) {
        if (v == 0 || g_overflow || vv.size() >= MAXPATH) {
            g_overflow = false;
            e.kind = 2;
            e.maxkey = mx;
            return;
        }
        if (v < n) {
            e.w = v;
            e.steps = step;
            e.maxkey = mx;
            return;
        }
        for (size_t j = 0; j < vv.size(); j++)
            if (vv[j] == v) {
                e.kind = 1;
                e.j = (u32)j;
                e.cyc.assign(vv.begin() + j, vv.end());
                e.maxkey = mx;
                return;
            }
        vv.push_back(v);
        if (v > mx) mx = v;
        v = d2_eval(v, c);
    }
}

// ------------------------------------------------------------------------------------------
// Output helpers
// ------------------------------------------------------------------------------------------
static std::string J;
static void jf(const char* fmt, ...) __attribute__((format(printf, 1, 2)));
static void jf(const char* fmt, ...) {
    char buf[512];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(buf, sizeof buf, fmt, ap);
    va_end(ap);
    J += buf;
}
static void jlist(const std::vector<u64>& v) {
    J += "[";
    for (size_t i = 0; i < v.size(); i++) jf("%s%" PRIu64, i ? "," : "", v[i]);
    J += "]";
}
static void census_json(const Census& C) {
    J += "\"cycles\":[";
    for (size_t i = 0; i < C.cyc.size(); i++) {
        jf("%s{\"id\":%zu,\"min\":%" PRIu64 ",\"found_from\":%" PRIu64 ",\"members\":", i ? "," : "", i, C.cyc[i].mn,
           C.cyc[i].found_from);
        jlist(C.cyc[i].mem);
        J += "}";
    }
    J += "],\"basin_small\":[";
    for (u64 n = 1; n <= SMALL && n <= C.N; n++) jf("%s%u", n > 1 ? "," : "", C.basinSmall[n]);
    J += "],\"entry\":[";
    for (int k = 0; k < NDEC; k++) {
        jf("%s[", k ? "," : "");
        bool first = true;
        for (int c = 0; c < NCODE; c++)
            if (C.cntEntry[k][c]) {
                jf("%s[%d,%" PRIu64 "]", first ? "" : ",", c, C.cntEntry[k][c]);
                first = false;
            }
        J += "]";
    }
    J += "],\"transient_hist\":[";
    for (int k = 0; k < NDEC; k++) {
        int top = 255;
        while (top > 0 && C.histTrans[k][top] == 0) top--;
        jf("%s[", k ? "," : "");
        for (int t = 0; t <= top; t++) jf("%s%" PRIu64, t ? "," : "", C.histTrans[k][t]);
        J += "]";
    }
    J += "],\"max_transient\":[";
    for (int k = 0; k < NDEC; k++) {
        jf("%s[", k ? "," : "");
        for (size_t b = 0; b < C.cyc.size(); b++)
            jf("%s[%" PRIu64 ",%" PRIu64 "]", b ? "," : "", C.maxTr[k][b], C.maxTrStart[k][b]);
        J += "]";
    }
    jf("],\"unresolved\":%" PRIu64 ",\"unresolved_min\":%" PRIu64 ",\"excursions\":%" PRIu64, C.unresolved,
       C.unresolvedMin, C.excursions);
}

// ------------------------------------------------------------------------------------------
// The stream
// ------------------------------------------------------------------------------------------
static const u32 SL = 1u << 17;  // odd integers per stream segment
static const size_t HITCAP = 1u << 22;
struct Cls {
    u32 M, nx, q, idx;
};
// sum of ln(image/n): the ratios are multiplied in groups of 16 and one logarithm is taken per group
struct LogSum {
    double sum = 0, prodr = 1;
    int cnt = 0;
    inline void add(u64 image, u64 n) {
        prodr *= (double)image / (double)n;
        if (++cnt == 16) flush();
    }
    inline void flush() {
        if (cnt) sum += log(prodr);
        prodr = 1;
        cnt = 0;
    }
};
struct DecStat {
    u64 starts = 0, inc = 0, inU = 0, incNotU = 0, fixed = 0, ge32 = 0;
    LogSum ls;
};
struct D2Stat {
    u64 starts = 0, inc = 0, incA = 0, incB = 0, fixed = 0;
    u64 totA = 0, totB = 0;   // starts of class A and of class B, increasing or not
    LogSum ls;
};
static Census CD, C2;   // DT and D2T
static double PT[5];    // seconds per phase of the stream, for the log only

struct Params {
    u64 N, NS, N2, X1, VIN;
    int dump, dump2;
};

static void run_sign(int c, const Params& P, u64 KS) {
    const u64 N = P.N, NS = P.NS, N2 = P.N2;
    CD.init(N);
    if (N2) C2.init(N2);
    // n = 1: P(1) = 2 is even and T_c(2) = 1, so DT_c(1) = 1 is a fixed point.
    {
        Exc e;
        e.kind = 1;
        e.j = 0;
        e.cyc.push_back(1);
        CD.add_exc(1, e);
    }
    DecStat ds[NDEC];
    D2Stat d2s[NDEC];
    ds[0].starts = 1;
    ds[0].fixed = 1;
    std::vector<u64> first12, first12b, fixedPts, twoCyc, ge32list;
    first12.push_back(1);
    std::map<u64, std::pair<u64, u64>> shapes;       // u / (largest prime factor) -> count, largest n
    u64 nonU_count = 0, nonU_max = 0;
    std::map<std::pair<u64, u64>, std::pair<u64, u64>> d2shapes;  // (shape of u, shape of R(u)) -> count, largest n
    std::vector<u64> d2fixed, d2notA, d2notB;   // fixed points; starts of class A / B that do not increase
    std::vector<u32> indeg(P.VIN + 1, 0);
    indeg[1] = 1;
    std::vector<u32> indegAbove(SMALL + 1, 0);   // preimages k > SMALL of the values v <= SMALL
    std::vector<u64> leastPre(SMALL + 1, 0);     // least preimage k <= N of the values v <= SMALL (0: none)
    leastPre[1] = 1;
    u64 ratD = 3, ratNn = 2;   // largest DT(n)/n over n >= 3, as a fraction (start below any real value)
    bool ratInit = false;
    u64 dumpHash = 1469598103934665603ULL, dumpHash2 = 1469598103934665603ULL;

    // residue classes: 3p + c = 0 (mod M) for p = 2g + 1  <=>  g = g0 (mod M)
    std::vector<Cls> cls;
    {
        // primes q >= 5 up to sqrt of the largest (3p+c)/2 of the stream, and their powers below SL
        u64 pKS = select1(KS < 4 ? 4 : KS);
        u64 um = (3 * pKS + 1) / 2 + 1;
        if (um > X1E) die("X1 is too small for the stream: need X1 >= (3 P(KS) + 1) / 2");
        for (size_t i = 2; i < SP.size(); i++) {
            u64 q = SP[i];
            if (q * q > um) break;
            for (u64 M = q; M == q || M < SL; M *= q) {
                u64 inv3 = (M % 3 == 1) ? (2 * M + 1) / 3 : (M + 1) / 3;
                u64 g0 = (c == 1) ? (M - (2 * inv3) % M) % M : (M - inv3) % M;
                Cls k;
                k.M = (u32)M;
                k.nx = (u32)g0;
                k.q = (u32)q;
                k.idx = (u32)(i + 1);
                cls.push_back(k);
            }
        }
    }
    std::vector<u64> segbits(SL / 64);
    std::vector<u32> segpre(SL / 64 + 1);
    std::vector<u64> hits(HITCAP + 2);
    std::vector<u64> pr(SL), prod(SL), acc(SL), cofv(SL), dv(SL);
    std::vector<u8> flag(SL);  // bit 0: (3p+c)/2 is prime; bit 1: wanted for D2T; bit 2: index <= NS
    std::vector<u64> exW(SL), exMax(SL);
    std::vector<u32> exSteps(SL);
    std::vector<u8> exKind(SL);
    std::vector<std::pair<u32, Exc>> exCyc;   // the rare excursions that close a cycle
    std::vector<u32> d2idx;    // positions in the segment of the primes P(P(n2))
    PIter it;                  // primes of the stream
    PIter itK;                 // primes used as indices k = P(n2)
    u64 nextK = 2;             // P(n2) for the next n2
    u64 n2 = 1;
    u64 kbase = 1;             // index of the last prime handled so far (2 is handled above)
    u64 pending = it.next();   // 7
    Exc e;
    u64 slowR = 0;
    int dec = 0;               // decade bucket of the stream index
    u64 decTop = 1;
    int dec2 = 0;
    u64 dec2Top = 1;
    bool done = false;
    for (u64 s = 0; !done; s++) {
        const u64 lo = 2 * s * (u64)SL + 1, hi = lo + 2 * (u64)SL - 2;
        if (hi > X1E) die("stream ran past the bitmap");
        u32 np = 0;
        const double tA = now();
        memset(segbits.data(), 0, SL / 8);
        if (s == 0) {
            for (u64 p : {3ULL, 5ULL}) {
                u32 i = (u32)((p - lo) >> 1);
                segbits[i >> 6] |= 1ULL << (i & 63);
                pr[np++] = p;
            }
        }
        while (pending && pending <= hi) {
            u32 i = (u32)((pending - lo) >> 1);
            segbits[i >> 6] |= 1ULL << (i & 63);
            pr[np++] = pending;
            pending = it.next();
        }
        for (u32 j = 0; j < np; j++) prod[j] = acc[j] = 1;
        {
            u32 run = 0;
            for (u32 w = 0; w < SL / 64; w++) {
                segpre[w] = run;
                run += popc(segbits[w]);
            }
        }
        const double tB = now();
        PT[0] += tB - tA;
        // every position of every class is visited; the positions that hold a prime are kept
        size_t nh = 0;
        const u64* sb = segbits.data();
        u64* hb = hits.data();
        for (size_t ci = 0; ci < cls.size(); ci++) {
            Cls& k = cls[ci];
            u32 nx = k.nx;
            const u32 M = k.M;
            const u64 tag = (u64)ci << 32;
            while (nx < SL) {
                hb[nh] = tag | nx;
                nh += (sb[nx >> 6] >> (nx & 63)) & 1;
                nx += M;
            }
            k.nx = nx - SL;
            if (nh > HITCAP - SL) die("hit buffer too small");
        }
        for (size_t h = 0; h < nh; h++) {
            const u32 nx = (u32)hb[h];
            const Cls& k = cls[hb[h] >> 32];
            const u32 j = segpre[nx >> 6] + popc(sb[nx >> 6] & ((1ULL << (nx & 63)) - 1));
            prod[j] *= k.q;
            acc[j] *= k.idx;
        }
        const double tC = now();
        PT[1] += tC - tB;
        // which primes of the segment are P(P(n2)) for some n2 <= N2
        d2idx.clear();
        if (N2) {
            while (n2 + d2idx.size() <= N2 && nextK <= kbase + np) {
                d2idx.push_back((u32)(nextK - kbase - 1));
                nextK = (nextK == 2) ? 3 : (nextK == 3) ? 5 : itK.next();
            }
        }
        // phase A: cofactors
        size_t di = 0;
        for (u32 j = 0; j < np; j++) {
            const u64 k = kbase + 1 + j;
            u8 f = 0;
            if (di < d2idx.size() && d2idx[di] == j) {
                f |= 2;
                di++;
            }
            if (k <= NS) f |= 4;
            flag[j] = f;
            if (!f) continue;
            const u64 u = (3 * pr[j] + c) >> 1;
            const u64 uo = u >> ctz(u);
            const u64 cf = prod[j] == 1 ? uo : uo / prod[j];
            cofv[j] = cf;
            if (cf > 6) prefetch_rank1(cf);
        }
        const double tD = now();
        PT[2] += tD - tC;
        exCyc.clear();
        // phase B: DT values
        for (u32 j = 0; j < np; j++) {
            if (j + 24 < np && flag[j + 24] && cofv[j + 24] > 6) prefetch_rank1(cofv[j + 24]);
            if (!flag[j]) continue;
            const u64 cf = cofv[j];
            const u64 k = kbase + 1 + j;
            u64 d;
            if (cf == 1) {
                d = acc[j];
                // (3p+c)/2 itself may be one of the sieving primes
                if (prod[j] == ((3 * pr[j] + c) >> 1) && isprime1(prod[j])) flag[j] |= 1;
            } else if (isprime1(cf)) {
                d = acc[j] * rank1(cf);
                const u64 u = (3 * pr[j] + c) >> 1;
                if (cf == u) flag[j] |= 1;
            } else {
                slowR++;
                d = Rfun((3 * pr[j] + c) >> 1);
            }
            dv[j] = d;
            if (k <= N) {
                if (d < k) CD.prefetch(d);
                else {
                    dt_excursion(k, pr[j], c, e, (flag[j] & 1) ? (3 * pr[j] + c) >> 1 : 0);
                    exKind[j] = (u8)e.kind;
                    exW[j] = e.w;
                    exSteps[j] = e.steps;
                    exMax[j] = e.maxkey;
                    if (e.kind == 0) CD.prefetch(e.w);
                    if (e.kind == 1) exCyc.push_back(std::make_pair(j, e));
                }
            }
        }
        const double tE = now();
        PT[3] += tE - tD;
        // phase C: in increasing order of the index
        di = 0;
        for (u32 j = 0; j < np; j++) {
            if (j + 24 < np && (flag[j + 24] & 4) && dv[j + 24] < kbase && kbase < N) CD.prefetch(dv[j + 24]);
            const u8 f = flag[j];
            if (!f) continue;
            const u64 k = kbase + 1 + j;   // the index of the prime: p = P(k)
            const u64 p = pr[j], d = dv[j];
            const bool inU = f & 1;
            if (f & 4) {
                while (k > decTop) {
                    dec++;
                    decTop *= 10;
                }
                DecStat& S = ds[dec];
                S.starts++;
                S.ls.add(d, k);
                if (k <= 12) first12.push_back(d);
                if (k <= N && d <= P.VIN) {
                    indeg[d]++;
                    if (d <= SMALL && k > SMALL) indegAbove[d]++;
                    if (d <= SMALL && leastPre[d] == 0) leastPre[d] = k;
                }
                if (P.dump && k <= (u64)P.dump) dumpHash = (dumpHash ^ d) * 1099511628211ULL;
                if (2 * d >= 3 * k) {
                    S.ge32++;
                    if (ge32list.size() < 50) ge32list.push_back(k);
                }
                if (k >= 3 && (!ratInit || (u128)d * ratNn > (u128)ratD * k)) {
                    ratD = d;
                    ratNn = k;
                    ratInit = true;
                }
                if (d > k) {
                    S.inc++;
                    if (inU) S.inU++;
                    else {
                        S.incNotU++;
                        nonU_count++;
                        nonU_max = k;
                        u64 fs[64];
                        const u64 u = (3 * p + c) >> 1;
                        int nf = factor(u, fs);
                        u64 big = *std::max_element(fs, fs + nf);
                        auto& sh = shapes[u / big];
                        sh.first++;
                        sh.second = k;
                    }
                } else if (d == k) {
                    S.fixed++;
                    fixedPts.push_back(k);
                }
                if (k <= N) {
                    if (d < k) CD.add_drop(k, d);
                    else {
                        e.kind = exKind[j];
                        e.w = exW[j];
                        e.steps = exSteps[j];
                        e.maxkey = exMax[j];
                        if (e.kind == 1) {
                            for (auto& pe : exCyc)
                                if (pe.first == j) e = pe.second;
                        }
                        CD.add_exc(k, e);
                        if (e.kind != 2) {
                            CD.excSteps += e.steps;
                            CD.note_key(k, e.maxkey);
                            if (e.maxkey > p) {
                                if (inU && e.maxkey == ((3 * p + c) >> 1)) CD.note_ratio(k, d);
                                else if (e.maxkey <= X1E) CD.note_ratio(k, rank1(e.maxkey));
                                else {
                                    u64 ub = rank2_upper(e.maxkey);
                                    if (ub == 0) {
                                        g_overflow = false;
                                        die("largest prime of an excursion is above X2MAX");
                                    }
                                    if (CD.ratio_beats(k, ub)) CD.note_ratio(k, rank2(e.maxkey));
                                }
                            }
                        }
                    }
                } else if (d > k) {
                    // beyond the census: look for a 2-cycle {k, d}
                    u64 back = inU ? Rfun((3 * ((3 * p + c) >> 1) + c) >> 1) : dt_eval(d, c);
                    if (g_overflow) {
                        g_overflow = false;
                        die("2-cycle search needs a prime above X2MAX");
                    }
                    if (back == k) twoCyc.push_back(k);
                }
            }
            if (f & 2) {
                // p = P(P(n2)):  D2T_c(n2) = R(d)
                const u64 m = n2;
                u64 bigd = 1;
                const u64 v = Rfun_big(d, bigd);
                const u64 sd = d / bigd;   // d divided by its largest prime factor
                while (m > dec2Top) {
                    dec2++;
                    dec2Top *= 10;
                }
                D2Stat& S = d2s[dec2];
                S.starts++;
                S.ls.add(v, m);
                if (m <= 12) first12b.push_back(v);
                if (P.dump2 && m <= (u64)P.dump2) dumpHash2 = (dumpHash2 ^ v) * 1099511628211ULL;
                if (inU && sd == 1) {
                    S.totA++;
                    if (v <= m && d2notA.size() < 50) d2notA.push_back(m);
                }
                if (inU && sd == 3) {
                    S.totB++;
                    if (v <= m && d2notB.size() < 50) d2notB.push_back(m);
                }
                if (v > m) {
                    S.inc++;
                    u64 su = 1;
                    if (!inU) {
                        u64 fs[64];
                        const u64 u = (3 * p + c) >> 1;
                        int nf = factor(u, fs);
                        su = u / *std::max_element(fs, fs + nf);
                    }
                    if (su == 1 && sd == 1) S.incA++;
                    if (su == 1 && sd == 3) S.incB++;
                    auto& sh = d2shapes[std::make_pair(su, sd)];
                    sh.first++;
                    sh.second = m;
                } else if (v == m) {
                    S.fixed++;
                    d2fixed.push_back(m);
                }
                if (v < m) C2.add_drop(m, v);
                else {
                    d2_excursion(m, v, c, e);
                    C2.add_exc(m, e);
                    if (e.kind != 2) {
                        C2.excSteps += e.steps;
                        C2.note_key(m, e.maxkey);
                        C2.note_ratio(m, e.maxkey);
                    }
                }
                n2++;
            }
        }
        PT[4] += now() - tE;
        kbase += np;
        if (kbase >= NS && (N2 == 0 || n2 > N2)) done = true;
        if ((s & 0x3FFF) == 0x3FFF)
            logmsg("c=%+d  index %" PRIu64 "  prime %" PRIu64 "  n2 %" PRIu64 "  dt evals %" PRIu64 "  tier-2 sieves %" PRIu64
                   "  tier-2 top %.3e",
                   c, kbase, hi, n2, g_dt_evals, t2_local_sieves, 30.0 * (double)SV.cur);
    }
    (void)KS;
    logmsg("seconds: collect %.1f, walk %.1f, cofactors %.1f, values %.1f, census %.1f; %zu classes", PT[0], PT[1], PT[2], PT[3],
           PT[4], cls.size());
    for (int i = 0; i < 5; i++) PT[i] = 0;
    // ---- output for this sign ----
    for (int k = 0; k < NDEC; k++) {
        ds[k].ls.flush();
        d2s[k].ls.flush();
    }
    jf("\"%s\":{", c == 1 ? "+1" : "-1");
    J += "\"dt\":{\"first12\":";
    jlist(first12);
    J += ",\"by_decade\":[";
    for (int k = 0; k < NDEC; k++)
        jf("%s{\"starts\":%" PRIu64 ",\"inc\":%" PRIu64 ",\"inU\":%" PRIu64 ",\"inc_not_U\":%" PRIu64 ",\"fixed\":%" PRIu64
           ",\"ge_3n_over_2\":%" PRIu64 ",\"sumlog\":%.9f}",
           k ? "," : "", ds[k].starts, ds[k].inc, ds[k].inU, ds[k].incNotU, ds[k].fixed, ds[k].ge32, ds[k].ls.sum);
    J += "],\"fixed_points\":";
    jlist(fixedPts);
    J += ",\"two_cycles_beyond_census\":";
    jlist(twoCyc);
    J += ",\"n_with_2DT_ge_3n\":";
    jlist(ge32list);
    jf(",\"max_ratio_n_ge_3\":[%" PRIu64 ",%" PRIu64 "]", ratD, ratNn);
    jf(",\"nonU_increases\":{\"count\":%" PRIu64 ",\"largest_n\":%" PRIu64 ",\"shapes\":[", nonU_count, nonU_max);
    {
        bool first = true;
        for (auto& kv : shapes) {
            jf("%s[%" PRIu64 ",%" PRIu64 ",%" PRIu64 "]", first ? "" : ",", kv.first, kv.second.first, kv.second.second);
            first = false;
        }
    }
    J += "]},";
    census_json(CD);
    // largest value visited and largest ratio, by decade bucket of the start
    J += ",\"max_value\":[";
    for (int k = 0; k < NDEC; k++) {
        u64 key = CD.maxKey[k], v = 0;
        if (key) {
            v = rank_any(key);
            if (v == 0) die("largest prime visited is above X2MAX");
        }
        jf("%s[%" PRIu64 ",%" PRIu64 ",%" PRIu64 "]", k ? "," : "", v, key, CD.maxKeyStart[k]);
    }
    J += "],\"max_ratio\":[";
    for (int k = 0; k < NDEC; k++) jf("%s[%" PRIu64 ",%" PRIu64 "]", k ? "," : "", CD.ratV[k], CD.ratN[k]);
    J += "],\"indegree\":{";
    {
        jf("\"vmax\":%" PRIu64 ",\"first\":[", P.VIN);
        for (u64 v = 1; v <= SMALL && v <= P.VIN; v++) jf("%s%u", v > 1 ? "," : "", indeg[v]);
        J += "],\"first_from_above\":[";
        for (u64 v = 1; v <= SMALL && v <= P.VIN; v++) jf("%s%u", v > 1 ? "," : "", indegAbove[v]);
        J += "],\"least_preimage\":[";
        for (u64 v = 1; v <= SMALL && v <= P.VIN; v++) jf("%s%" PRIu64, v > 1 ? "," : "", leastPre[v]);
        J += "],\"by_range\":[";
        bool first = true;
        for (u64 top = 100; top <= P.VIN; top *= 10) {
            u64 h[8] = {0, 0, 0, 0, 0, 0, 0, 0};
            u32 mx = 0;
            u64 arg = 0;
            for (u64 v = 1; v <= top; v++) {
                h[std::min<u32>(indeg[v], 7)]++;
                if (indeg[v] > mx) {
                    mx = indeg[v];
                    arg = v;
                }
            }
            jf("%s{\"top\":%" PRIu64 ",\"hist\":[%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",%" PRIu64
               ",%" PRIu64 "],\"max\":%u,\"argmax\":%" PRIu64 "}",
               first ? "" : ",", top, h[0], h[1], h[2], h[3], h[4], h[5], h[6], h[7], mx, arg);
            first = false;
        }
        J += "],\"no_preimage\":[";
        int cnt = 0;
        for (u64 v = 1; v <= P.VIN && v <= SMALL; v++)
            if (indeg[v] == 0) {
                jf("%s%" PRIu64, cnt ? "," : "", v);
                cnt++;
            }
        J += "]}";
    }
    jf(",\"slow_path\":%" PRIu64 ",\"dump_hash\":\"%016" PRIx64 "\"}", slowR, dumpHash);
    if (N2) {
        J += ",\"d2\":{\"first12\":";
        jlist(first12b);
        J += ",\"by_decade\":[";
        for (int k = 0; k < NDEC; k++)
            jf("%s{\"starts\":%" PRIu64 ",\"inc\":%" PRIu64 ",\"inc_A\":%" PRIu64 ",\"inc_B\":%" PRIu64 ",\"class_A\":%" PRIu64
               ",\"class_B\":%" PRIu64 ",\"fixed\":%" PRIu64 ",\"sumlog\":%.9f}",
               k ? "," : "", d2s[k].starts, d2s[k].inc, d2s[k].incA, d2s[k].incB, d2s[k].totA, d2s[k].totB, d2s[k].fixed,
               d2s[k].ls.sum);
        jf("],\"dump_hash\":\"%016" PRIx64 "\",\"fixed_points\":", dumpHash2);
        jlist(d2fixed);
        J += ",\"class_A_not_increasing\":";
        jlist(d2notA);
        J += ",\"class_B_not_increasing\":";
        jlist(d2notB);
        J += ",\"increase_shapes\":[";
        {
            bool first = true;
            for (auto& kv : d2shapes) {
                jf("%s[%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",%" PRIu64 "]", first ? "" : ",", kv.first.first, kv.first.second,
                   kv.second.first, kv.second.second);
                first = false;
            }
        }
        J += "],";
        census_json(C2);
        J += ",\"max_value\":[";
        for (int k = 0; k < NDEC; k++) jf("%s[%" PRIu64 ",%" PRIu64 "]", k ? "," : "", C2.maxKey[k], C2.maxKeyStart[k]);
        J += "],\"max_ratio\":[";
        for (int k = 0; k < NDEC; k++) jf("%s[%" PRIu64 ",%" PRIu64 "]", k ? "," : "", C2.ratV[k], C2.ratN[k]);
        J += "]}";
    }
    J += "}";
}

// ------------------------------------------------------------------------------------------
// The two inequalities of Dusart at the primes of the table
// ------------------------------------------------------------------------------------------
//   (L)  pi(x) >= x / (ln x - 1)    for x >= 5393
//   (U)  pi(x) <= x / (ln x - 1.1)  for x >= 60184
// Both right sides increase with x and pi is a step function, so on the real line (U) is tightest at a
// prime q, where it reads  q/k >= ln q - 1.1  (k the index of q), and (L) is tightest just below a prime
// q, where it reads  q/(k-1) <= ln q - 1.  The margins reported are  q/k - ln q + 1.1  (must be >= 0)
// and  q/(k-1) - ln q + 1  (must be <= 0).
static void dusart_check() {
    const u64 b0 = std::min<u64>(NBLK, 40000000 / 1920 + 1);
    const u64 exactTop = 1920 * b0 - 1;   // primes up to here one by one, the blocks from b0 on as blocks
    PIter it;
    u64 k = 3;
    double minU = 1e9, maxL = -1e9;       // min of q/k - ln q + 1.1 (q >= 60184); max of q/(k-1) - ln q + 1 (q > 5393)
    u64 argU = 0, argL = 0, lastFailU = 0, lastFailL = 0;
    double alpha = 1e9, cmax = 0;         // over primes q < 60184, q != 3
    u64 argAlpha = 0, argC = 0;
    {
        // q = 2 and q = 5 by hand (3 is excluded)
        double a2 = log(2.0 / 1.0) / log(2.0), a5 = log(5.0 / 3.0) / log(5.0);
        alpha = a2;
        argAlpha = 2;
        if (a5 < alpha) {
            alpha = a5;
            argAlpha = 5;
        }
        cmax = 1.0 * log(2.0) / 2.0;
        argC = 2;
        double c5 = 3.0 * log(5.0) / 5.0;
        if (c5 > cmax) {
            cmax = c5;
            argC = 5;
        }
    }
    for (;;) {
        u64 q = it.next();
        if (q == 0 || q > exactTop) break;
        k++;
        double g = (double)q / (double)k, L = log((double)q);
        if (q < 60184) {
            double a = log(g) / L;
            if (a < alpha) {
                alpha = a;
                argAlpha = q;
            }
            double cc = L / g;
            if (cc > cmax) {
                cmax = cc;
                argC = q;
            }
            if (g < L - 1.1) lastFailU = q;
        } else {
            double m = g - L + 1.1;
            if (m < minU) {
                minU = m;
                argU = q;
            }
        }
        // (L) on the real interval [previous prime, q): the worst point is just below q, where pi = k - 1
        double g1 = (double)q / (double)(k - 1);
        if (q <= 5393) {
            if (g1 > L - 1) lastFailL = q;
        } else {
            double m = g1 - L + 1;
            if (m > maxL) {
                maxL = m;
                argL = q;
            }
        }
    }
    // beyond exactTop: one test per 64-byte block, valid for every prime of the block
    u64 failBlocks = 0;
    double minUb = 1e9, maxLb = -1e9;
    for (u64 b = b0; b < NBLK; b++) {
        if (CUM[b + 1] == CUM[b]) continue;
        double xa = 1920.0 * (double)b, xb = xa + 1920.0;
        double ka = (double)(CUM[b] + 3), kb = (double)(CUM[b + 1] + 3);
        double lowU = xa / kb - log(xb) + 1.1;       // <= q/k - ln q + 1.1 for every prime q of the block
        double upL = xb / ka - log(xa) + 1;          // >= q/(k-1) - ln q + 1
        if (lowU < minUb) minUb = lowU;
        if (upL > maxLb) maxLb = upL;
        if (lowU < 0 || upL > 0) failBlocks++;
    }
    jf("\"dusart\":{\"exact_top\":%" PRIu64 ",\"block_top\":%" PRIu64
       ",\"min_U_margin\":%.9f,\"argmin_U\":%" PRIu64 ",\"max_L_margin\":%.9f,\"argmax_L\":%" PRIu64
       ",\"last_prime_violating_U\":%" PRIu64 ",\"last_prime_with_L_failing_just_below\":%" PRIu64
       ",\"block_min_U_margin\":%.9f,\"block_max_L_margin\":%.9f,\"failing_blocks\":%" PRIu64
       ",\"alpha\":%.12f,\"alpha_at\":%" PRIu64 ",\"cmax\":%.12f,\"cmax_at\":%" PRIu64 "}",
       exactTop, X1E, minU, argU, maxL, argL, lastFailU, lastFailL, minUb, maxLb, failBlocks, alpha, argAlpha, cmax, argC);
}

static u64 argu(int argc, char** argv, const char* key, u64 dflt) {
    size_t n = strlen(key);
    for (int i = 1; i < argc; i++)
        if (!strncmp(argv[i], key, n) && argv[i][n] == '=') return strtoull(argv[i] + n + 1, nullptr, 10);
    return dflt;
}

int main(int argc, char** argv) {
    T0 = now();
    {
        u32 one = 1;
        if (*(u8*)&one != 1) die("little-endian machine required");
    }
    Params P;
    P.N = argu(argc, argv, "N", 1000000);
    P.NS = argu(argc, argv, "NS", P.N);
    P.N2 = argu(argc, argv, "N2", 0);
    P.X1 = argu(argc, argv, "X1", 0);
    P.VIN = argu(argc, argv, "VIN", 1000000);
    P.dump = (int)argu(argc, argv, "DUMP", 0);
    P.dump2 = (int)argu(argc, argv, "DUMP2", 0);
    X2MAX = argu(argc, argv, "X2MAX", 4000000000000ULL);
    int signs = (int)argu(argc, argv, "SIGNS", 3);  // 1: only c=+1, 2: only c=-1, 3: both
    u64 t2pi = argu(argc, argv, "T2PI", 0);        // report pi(T2PI), computed through tier 2
    if (P.NS < P.N) P.NS = P.N;
    if (P.VIN > P.N) P.VIN = P.N;
    if (P.X1 == 0) die("X1 must be given");
    init_small((u64)sqrt((double)X2MAX) + 1000);
    SV.init();
    LBC = new LocalBlock[LBCN];
    build_tier1(P.X1);
    logmsg("tier 1: primes below %" PRIu64 ", pi = %" PRIu64, X1E + 1, PI1);
    // stream limit as a prime index: the DT statistics need n <= NS, D2T needs the primes P(P(n)), n <= N2
    u64 KS = P.NS;
    if (P.N2) {
        if (P.N2 > PI1) die("N2 above the table");
        u64 k2 = select1(P.N2);
        if (k2 > KS) KS = k2;
    }
    if (KS > PI1) die("stream limit above the table");
    J = "{";
    jf("\"params\":{\"N\":%" PRIu64 ",\"NS\":%" PRIu64 ",\"N2\":%" PRIu64 ",\"X1\":%" PRIu64 ",\"X1_effective\":%" PRIu64
       ",\"X2MAX\":%" PRIu64 ",\"KS\":%" PRIu64 ",\"entry_threshold\":%" PRIu64 "},",
       P.N, P.NS, P.N2, P.X1, X1E, X2MAX, KS, SMALL);
    // table checks
    J += "\"table\":{";
    jf("\"pi_X1\":%" PRIu64, PI1);
    for (u64 x : {1000ULL, 1000000ULL, 1000000000ULL, 10000000000ULL})
        if (x <= X1E) jf(",\"pi_%" PRIu64 "\":%" PRIu64, x, rank1(x));
    {
        // select and rank agree on a deterministic sample
        u64 bad = 0, tested = 0, x = 88172645463325252ULL;
        for (int i = 0; i < 200000; i++) {
            x ^= x << 13;
            x ^= x >> 7;
            x ^= x << 17;
            u64 k = 1 + x % PI1;
            u64 p = select1(k);
            if (!isprime1(p) || rank1(p) != k) bad++;
            tested++;
        }
        jf(",\"select_rank_sample\":%" PRIu64 ",\"select_rank_bad\":%" PRIu64, tested, bad);
        if (bad) die("select/rank mismatch");
    }
    jf(",\"P_KS\":%" PRIu64 ",\"P_N\":%" PRIu64, select1(KS), select1(P.N));
    if (P.N2) jf(",\"P_N2\":%" PRIu64, select1(P.N2));
    J += "},";
    dusart_check();
    logmsg("table checks done");
    J += ",\"signs\":{";
    bool first = true;
    for (int c : {1, -1}) {
        if (!(signs & (c == 1 ? 1 : 2))) continue;
        if (!first) J += ",";
        first = false;
        run_sign(c, P, KS);
        logmsg("sign %+d done: dt evals %" PRIu64 ", d2 evals %" PRIu64 ", rho %" PRIu64 ", tier-2 rank %" PRIu64 " select %" PRIu64
               " local sieves %" PRIu64 " segments %" PRIu64 ", big prime tests %" PRIu64 " proofs %" PRIu64,
               c, g_dt_evals, g_d2_evals, g_rho_calls, g_rank2_calls, g_select2_calls, t2_local_sieves, t2_segments,
               g_big_prime_tests, g_big_prime_proofs);
    }
    J += "},";
    // pi(T2PI) through tier 2 (the tier-2 sieve is extended to T2PI if the census has not reached it)
    if (t2pi > X1E) {
        u64 y = t2pi;
        while (!isprime_big(y)) y--;   // the largest prime <= T2PI
        u64 r = rank2(y);
        if (g_overflow || r == 0) die("T2PI is above X2MAX");
        jf("\"tier2_pi\":{\"x\":%" PRIu64 ",\"largest_prime_below\":%" PRIu64 ",\"pi\":%" PRIu64 "},", t2pi, y, r);
    }
    jf("\"work\":{\"dt_evals\":%" PRIu64 ",\"d2_evals\":%" PRIu64 ",\"rho_calls\":%" PRIu64 ",\"tier2_rank_calls\":%" PRIu64
       ",\"tier2_select_calls\":%" PRIu64 ",\"tier2_local_sieves\":%" PRIu64 ",\"tier2_top\":%" PRIu64
       ",\"primality_tests_above_X1\":%" PRIu64 ",\"primality_proofs_by_trial_division\":%" PRIu64 "}",
       g_dt_evals, g_d2_evals, g_rho_calls, g_rank2_calls, g_select2_calls, t2_local_sieves, 30 * SV.cur, g_big_prime_tests,
       g_big_prime_proofs);
    J += "}\n";
    fputs(J.c_str(), stdout);
    logmsg("done");
    return 0;
}
