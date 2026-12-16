"""Exact checks for Drop-escape-packing.md. Python 3.10+, standard library."""
from fractions import Fraction as F
from itertools import product


def numerical():
    m = 2**71
    # Estimates made on a single child or a child list.
    rise, ordinary = F(3*m+1, 2*m), F(9*m+5, 8*m)
    assert rise < F("1.51") and ordinary < F("1.126")
    assert F(4*(8*m-1), 3*(9*m+5)) > F("1.17")
    assert F(4*(16*m-1), 3*(9*m+5)) > F("2.36")
    assert F(8, 6) < F("1.34")
    assert F(3, 2)**3 > F(16, 5) and F(3, 2)**2 > 2
    assert F("1.51")*F("1.126")**3 < F("2.36")

    # Rational logarithm bounds by integer powers.
    assert 2**158496 < 3**100000 < 2**158497
    assert 5**1000 < 2**2322
    assert 128**100000 < 127**100000 * 2**1132
    assert 4115**100 < 2**1201
    assert 10**3 < 2**10
    # e > 1+1+1/2+1/6+1/24 and ln 2 > 2(1/3+1/81).
    assert F(65, 24)*2*(F(1, 3)+F(1, 81))*F("0.54") > 1

    alpha = F("1.58496")
    for a in (alpha, F("1.58497")+F(1, 2*m)):
        v, c = 2*a-3, a-F(3, 2)
        tau = F("0.01132")
        assert (2+tau)*(1-v)/2+(tau-1)*v < F("0.667")
        assert 1-2*v < F("0.661")
        assert ((F(1, 2)-2*c)*F("0.322")+c*F("2.322")
                + F(1, 2)-3*c < F("0.549"))
    assert F("0.667")+F(21, 1000) == F("0.688")
    for h, lb, delta in [(F("0.688"), 1, F(1, 20)),
                         (F("0.661"), 1, F(2, 25)),
                         (F("0.549"), F("2.322"), F(1, 10))]:
        slope = h*(2+delta)/alpha + lb*delta/(2*alpha-2)
        constant = 4+h*(1+F("12.01")/alpha)
        assert slope+constant/256 < F("0.98")
    # Section 5. Generate lists with at most two simple children for e=3.
    lam, c, x = F("1.675"), F("0.039"), F("0.004")
    r, t = 1/lam**2+c+x, 1/lam+1/lam**2+c+x
    assert F(9, 8)**3 > F("1.34") and t < 1
    z3 = sum(lam**(-2*j)/(1-c-x)**(j+1) for j in range(3))-1-r
    z4 = t*t/(1-t)
    assert 0 < z3 < c*lam**3 and 0 < z4 < x*2**14*lam**3
    assert lam**5000 < 2**3721 and 1024**2000 < 8*1023**2000
    assert F("0.7442")+F("0.585")*F("0.0015") < F("0.746")
    assert 7**1000 < 2**2808 and 13*7 < 16*6
    for fraction, delta in ((F(1, 1000), F(1, 200)),
                            (F(1, 2000), F(1, 100))):
        h = F("0.746")+24*fraction
        slope = h*(2+delta)/alpha + F("2.808")*delta/(2*alpha-2)
        constant = 5+h*(1+F("12.01")/alpha)
        assert slope+constant/1024 < F("0.998")
    print("All child, cost and height inequalities passed.")


def tree_cases(joint):
    # U is a single rise, L a simple leaf, tuples are complex nodes.
    # Include examples with an inserted 1 either side of a nested node.
    if joint:
        for arity in (4, 5):
            for order in (0, 1):
                inner = ("L",)*(arity-1) + (("U", "L") if order else ("L", "U"))
                for i in range(4):
                    children = ["L"]*4
                    children[i] = inner
                    for pos in (3, 4):
                        yield tuple(children[:pos]+["U"]+children[pos:])
    else:
        for arity in (2, 3, 4):
            for children in product(("L", "U", ("L", "L")), repeat=arity):
                yield children


def trace(node, joint):
    """Build one deterministic trace and count each random choice."""
    events = []
    def visit(tree, stack):
        if tree == "U":
            events.append((1, stack, "rise"))
            return
        if tree == "L":
            events.extend([(1, stack, "leaf"), (2, stack, "end-leaf")])
            return
        events.extend([(1, stack, "open"), (1, stack, "second")])
        if joint:
            children = tuple(t for t in tree if t != "U")
            assert len(children) >= 4 and len(children)+1 == len(tree)
            before = tree[-2] == "U"
            assert before or tree[-1] == "U"
            for i, child in enumerate(children):
                last = i+1 == len(children)
                if i >= 3:
                    events.append((None, stack, "final-bit"))
                if last:
                    events.append((None, stack, "placement"))
                if last and before:
                    events.append((1, stack, "inserted"))
                continuation = ("close" if before else "insert") if last else (
                    "second-child" if i == 0 else "third-child" if i == 1 else "more")
                visit(child, stack+(continuation,))
                if last and not before:
                    events.append((1, stack, "inserted"))
            events.append((4, stack, "close"))
        else:
            assert len(tree) >= 2
            for i, child in enumerate(tree):
                if i:
                    events.append((None, stack, "final-bit"))
                continuation = "close" if i+1 == len(tree) else "more"
                visit(child, stack+(continuation,))
            events.append((3+tree.count("U"), stack, "close"))
    visit(node, ())
    labels = [lab for _, _, lab in events]
    alphabet = {state for _, stack, _ in events for state in stack}
    assert len(alphabet) <= (5 if joint else 2)
    a = labels.count("rise")+labels.count("inserted")
    l, c = labels.count("leaf"), labels.count("open")
    digits = [digit for digit, _, _ in events if digit is not None]
    assert len(digits) == a+2*l+3*c
    assert sum(digits) == a+3*l+5*c+sum(max(0, e-3) for e in digits)
    assert labels.count("final-bit") == (l+c-1-3*c if joint else a+l-1)
    if joint:
        assert labels.count("placement") == c == a


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    numerical()
    tested = 0
    for joint in (False, True):
        for case in tree_cases(joint):
            trace(case, joint)
            tested += 1
    print("Tree bookkeeping checked on", tested, "formal examples.")
