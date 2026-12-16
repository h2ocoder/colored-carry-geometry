"""Integer and rational checks for research/Drop-branch-weight.md."""
from fractions import Fraction as F


def verify():
    t, f = F("0.741"), F("0.4201")
    assert 0 < t < 1 and 0 < f < 1
    assert t**3+2*t**7*f**4/(1-f) < f
    j = 1+t+t*t+t**3
    d = t*t*(1+t*f**3)/(1-f)
    v = 2*t**3*f**4*j/(1-f)
    assert d < 1 and v < F("0.118")
    r = t**4+t**5*(1+f)/(1-f)
    q = (1+t)*F("1.118")/(1-f)+1+t*(1+f)/(1-f)
    assert r < 1 and F("1.118")+f*q/(1-r) < 25*t
    assert t**1000 * 2**433 > 1
    decay = F(4, 9)
    assert decay**1000 * F(16, 3)**433 < F("0.918")**1000
    assert 25*(1-decay)/(1-F("0.918")) < 170
    k = F(5, 9)*(5-4*F(8, 9)**5)
    assert k < F("1.55") and 170*F("1.55") < 264
    assert 25*F("1.55") < 69*F("0.567")
    assert 25**1000 * F("1.55")**433 < (54*F("0.567"))**1000
    print("Prefix, continuation and depth bounds passed.")
    print("Complex starts < 25 Y^0.433, W < 170 v^0.433.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
