"""Independent enumeration for section 5: n = 5b+p, b,p >= 1, N = 3n+b, s = 2n, 2^N > 9^n, n < 128."""
cnt = 0; bad = []
for b in range(1, 26):
    for p in range(1, 128):
        n = 5*b + p
        if n >= 128: break
        D = 2**(3*n + b) - 9**n
        if D > 0:
            cnt += 1
            if not D > 5*(9**p - 8**p):
                bad.append((n, b))
            # divisibility directly as a second check
            assert (5*(9**p - 8**p)) % D != 0
print("admissible pairs n<128:", cnt, " failures of Delta > 5(9^p-8^p):", bad)
# Also n in [128, 2000]: divisibility never holds (direct, redundant with the analytic argument)
c2 = 0
for n in range(128, 2001):
    for b in range(1, (n-1)//5 + 1):
        p = n - 5*b
        D = 2**(3*n + b) - 9**n
        if D > 0:
            c2 += 1
            assert D > 5*(9**p - 8**p)
print("pairs 128<=n<=2000 also all satisfy Delta > 5(9^p-8^p):", c2)
