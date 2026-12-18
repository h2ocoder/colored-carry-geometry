# Scripts of the independent review of `Two-consecutive-copies.md`

Written by the reviewer of [`../../notes-audit-7.md`](../../notes-audit-7.md), independently of
`experiments/two_copies_one_circuit.py` and `experiments/two_copies_windows.py` (own
implementations of the carry, the continued fractions and the window searches). Exact
arithmetic; `indep4.py` uses numpy. Run from the repository root with
`PYTHONPATH=research/audit/scripts/notes-audit-7`.

| File | What it checks |
|---|---|
| `indep1.py` | sections 3.2–3.4 and 4: carries, one contraction length for each sign, constants, the merge and class identities |
| `indep2.py A` | all convergents for `a ≤ A` without the remainder filter; survivors of the size test |
| `indep3.py` | the three long windows of section 5.4, by iterating the affine maps (reads `experiments/two_copies_windows_results.json`) |
| `indep4.py` | vectorised re-implementation of the window searches of section 5.3 |
| `indep5.py`, `indep8.py` | details of the windows passing `|Δ| ≤ G`; the effect of widening the range of total contraction (need `indep4.py`) |
| `indep6.py` | Proposition 2 (2-adic descent) and the algebra of Theorem 1 and section 1.2 on 400 synthetic windows with `Δ ∣ G` forced |
| `indep7.py` | the size-test candidates of the saved one-circuit results against an own decoder (reads `experiments/two_copies_one_circuit_results.json`) |

These are checks by an independent reader. They are not kernel-checked and prove nothing by
themselves.
