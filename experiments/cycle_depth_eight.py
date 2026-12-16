"""Arithmetic and prefix counts for research/Cycle-depth-eight.md."""
from cycle_drop_bridge import P, Q, duration


def upper_neighbor(limit):
    """Least rational above alpha with denominator at most limit."""
    a, b, c, d = 1, 1, 2, 1
    while b + d <= limit:
        if (a+c)*Q < (b+d)*P:
            a, b = a+c, b+d
        else:
            assert (a+c)*Q > (b+d)*(P+1)
            c, d = a+c, b+d
    assert a*Q < b*P and c*Q > d*(P+1)
    assert b*c - a*d == 1 and d <= limit < b+d
    return c, d


def parent_cap(limit):
    """One opening odd, nonfinal children with cost < beta, one final child."""
    c, d = upper_neighbor(limit)
    lo = (P-Q)*d // (Q*c - P*d)
    hi = (P+1-Q)*d // (Q*c - (P+1)*d)
    assert lo == hi
    return 1 + hi + limit


def count_next(profile, threshold, times):
    """Counts by complete length in ones below threshold, and crossing prefixes.

    profile[j] = (number of ones, upper bound on number of complete words)
    for the fixed depth j. Cut at the end of the child reaching threshold.
    """
    live = [0]*threshold
    complete = [0]*threshold
    crossing = 0

    def append(ones, length, count):
        nonlocal crossing
        if ones >= threshold:
            crossing += count
        elif length == times[ones]:
            complete[ones] += count
        else:
            assert length == times[ones]-1
            live[ones] += count

    # An opening odd and the compulsory child one depth down.
    k, multiplicity = profile[-1]
    append(1+k, 1+times[k], multiplicity)
    for j, number in enumerate(live):
        if not number:
            continue
        for k, multiplicity in profile:
            # A depth-zero child closes the parent, so a live update
            # always advances to a strictly larger index.
            append(j+k, times[j]-1+times[k], number*multiplicity)
    return [(k, n) for k, n in enumerate(complete) if n], crossing


def prefix_maxima(threshold):
    times = [duration(i) for i in range(threshold)]
    profiles = [((0, 1), (1, 1))]
    maxima = {}
    for depth in range(2, 7):
        extensions = []
        maxima[depth] = 0
        for profile in profiles:
            choices, crossing = count_next(profile, threshold, times)
            maxima[depth] = max(maxima[depth], crossing)
            if depth < 6:
                extensions.extend(profile + (item,) for item in choices)
        profiles = extensions
    assert all(maxima[j] == 0 for j in range(2, 5))
    return maxima[5], maxima[6]


def check_drop(limit, exponent):
    """For y >= 2^exponent, ceil(k alpha)/k > alpha + 1/(2y)."""
    c, d = upper_neighbor(limit)
    assert (Q*c - (P+1)*d) * (1 << (exponent+1)) > Q*d
    print("y >= 2^%d, k <= %d, upper neighbor %d/%d" % (exponent, limit, c, d))


def check():
    # The depth-seven bound is established by cycle_drop_bridge.py.
    total = parent_cap(3523136465)
    assert total == 1523023625342009070
    assert 1000*total < 3*(1 << 71)
    assert 3**8 * 1000 < 27 * 2**8 * 999
    charge = parent_cap(79)
    assert charge == 1530 and parent_cap(charge) == 403853
    for lower, upper, threshold, expected in [
        (71, 90, 60, (25992, 8148150)),
        (90, 120, 80, (503064, 3058882560)),
    ]:
        assert 27*(1 << upper) < 1 << (duration(threshold)-1)
        h5, h6 = prefix_maxima(threshold)
        assert (h5, h6) == expected
        print("threshold", threshold, "prefix bounds", h5, h6)
        bound = max(parent_cap(charge), charge*4*h5, charge*3*h6)
        check_drop(bound, lower)
    check_drop(total, 120)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    check()
