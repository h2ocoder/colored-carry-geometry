// Independent check for J=17,...,1024 with Q=1. Build with -lgmpxx -lgmp.
// If |A*d-M*k|<=C and 0<d<=D, then |A/M-k/d|<=C/(M*d)<1/(2*d*d).
// Legendre's theorem makes the reduced positive k/d a convergent of A/M.
// For convergents, |A*d-M*k| is a Euclidean remainder.
#include <gmpxx.h>
#include <iostream>

int main() {
    unsigned tested = 0, searched = 0;
    for (unsigned J = 17; J <= 1024; ++J) {
        const mpz_class M = mpz_class(1) << J;
        mpz_class power;
        mpz_ui_pow_ui(power.get_mpz_t(), 3, J/4);
        const mpz_class D = 2*power, C = power - (mpz_class(1) << (J/4));
        if (2*C*D >= M) return 2;
        mpz_class A = 1;
        for (unsigned e = 0; e <= J; ++e, A *= 3) {
            ++tested;
            if (A*D+C < M) continue;
            ++searched;
            mpz_class u = A, v = M, q, r, prev = 1, cur = 0, d;
            bool initial = true;
            while (v != 0) {
                mpz_tdiv_qr(q.get_mpz_t(), r.get_mpz_t(), u.get_mpz_t(), v.get_mpz_t());
                d = q*cur + prev;
                if (d > D) break;
                if ((!initial || q != 0) && r <= C) {
                    std::cerr << "Unresolved " << J << ' ' << e << ' ' << d << '\n';
                    return 1;
                }
                initial = false;
                swap(u,v);
                swap(v,r);
                swap(prev,cur);
                swap(cur,d);
            }
        }
    }
    std::cout << "J=17..1024, " << tested << " exponent cases, " << searched
              << " continued fraction checks, no surviving pair.\n";
}
