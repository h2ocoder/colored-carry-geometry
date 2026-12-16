# Overnight research log · December 16, 2026

## Starting result · Indianapolis, before the first scheduled pass

The aim is to find an integer obstruction to a nontrivial positive
Collatz cycle through overlapping strict first drops. The rational
[spacing construction](Drop-spine-spacing.md) and the
[five-prime extension](Drop-spine-primes.md) show why height, common
binary strings, ternary histories and small-prime avoidance alone
cannot settle it.

[The missing-middle interval](Drop-middle-interval.md) gives an exact
way to combine the return equation with the
[two-sided residue class](Drop-spine-crt.md). At fixed counts write
$z=3^s/2^N$. If the exposed prefix and suffix contain $E$ odd inputs
altogether, every compatible minimum gives a point on a lattice of
spacing $3^E(1-z)$ in the scaled offset of the remaining word.
The lattice translation depends on the placement of the exposed
blocks. For an interior with a single line of complex nodes the
allowed interval is contained in $(5z/9,5-4(8/9)^5)$.
This gives a uniqueness test per exterior and a counting bound,
with the hypotheses given in the note. The script
[drop_middle_interval.py](../experiments/drop_middle_interval.py)
passed all checks. The 80 two-level possibilities at the illustrative
counts all fail. Those counts were already excluded for this class.

## Open questions

* Once the spacing exceeds the interval width, what can exclude
  the unique surviving point? For a fixed minimum, deeper lifts must
  preserve it. Try to force failure without assuming independence of
  the translates, or produce long surviving examples to test the limit.
* For a middle with several branches the bound involves the sum of
  $(4/9)^{\rm depth}$ over its complex nodes. Can the first-drop
  inequalities control that sum more sharply? How much survives
  when counts of halvings can exceed four?
* A finite exclusion should be labeled with its exact scope. A
  sparsity estimate alone cannot exclude a single exceptional cycle.
