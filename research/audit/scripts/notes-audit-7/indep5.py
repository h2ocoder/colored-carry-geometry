import indep4 as I
from math import ceil
# (1) details of the (a)-windows for mixed b=3, Smax=15 and 16
for Smax in (15, 16):
    st = I.run('mixed', Smax, 3, detail=True)
    print(Smax, {k: v for k, v in st.items() if k not in ('list','maxratio')})
    for (types, h, k, vs, pos, r, okb, ysk) in sorted(st['list'], key=lambda x: x[5]):
        print('   ', types, h, k, vs, 'pos' if pos else 'neg', round(r, 4), [round(x, 3) for x in ysk])
# (2) widen the V-range: monkeypatch by wrapping search with larger below/above
import math
orig_ceil = I.ceil
def wide(mode, Smax, b, extra):
    # crude: temporarily make ceil return +extra for the two calls in search
    I.ceil = lambda x: orig_ceil(x) + extra
    try:
        st = I.run(mode, Smax, b)
    finally:
        I.ceil = orig_ceil
    return {k: v for k, v in st.items() if k not in ('list','maxratio')}
print('wide mixed 16 3 (+3):', wide('mixed', 16, 3, 3))
print('wide mixed 16 2 (+4):', wide('mixed', 16, 2, 4))
print('wide same 12 3 (+3):', wide('same', 12, 3, 3))
print('wide same 14 2 (+4):', wide('same', 14, 2, 4))
print('wide mixed 13 4 (+2):', wide('mixed', 13, 4, 2))
