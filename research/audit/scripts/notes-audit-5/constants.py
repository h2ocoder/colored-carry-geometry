# Recompute the exponents and constants quoted in Trace-injectivity.md and Multi-conflict.md
from mpmath import mp, mpf, log, ceil
mp.dps = 60
p = log(2)/log(3); c = 1-p
print("p =", p); print("c = 1-p =", c)
print("1/(1+p)      =", 1/(1+p))
print("1/(1+p^2)    =", 1/(1+p**2))
print("r=log2(3/2)  =", log(mpf(3)/2)/log(2), " 1/p-1 =", 1/p-1)
print("(2-p)/(3-p)  =", (2-p)/(3-p), "(exponent from m^{3-p}<4W^{2-p})")
print("(1+c)/(2+c)  =", (1+c)/(2+c))
for g in (1,2,3,5,10,100,1000):
    print("alpha_%d ="%g, (1+g*c)/(1+g*(1+c)))
print("limit c/(1+c) =", c/(1+c))
print("1/(3p) =", 1/(3*p), " 2/(2+3p) =", 2/(2+3*p))
# rounding claims
claims = {2:"0.464975",3:"0.412596",5:"0.362680",10:"0.319298"}
for g,s in claims.items():
    a=(1+g*c)/(1+g*(1+c)); v=mpf(s)
    print(g, s, "upper bound?", v>=a, "within 1e-6?", v-a < mpf("1e-6"), "diff", v-a)
print("0.26957728970 > limit:", mpf("0.26957728970")>c/(1+c), mpf("0.26957728970")-c/(1+c))
print("0.57789347888 vs (1+c)/(2+c):", (1+c)/(2+c)-mpf("0.57789347888"))
