# Triage of uncited research notes, batch 4 (`Drop-shared-gaps` to `Index-derivative-orbits`, 46 notes)

## Coordinator's note (in place of the reader's summary)

The reader of this batch was interrupted (usage limit) before writing a summary. This file is **partial**:
43 of the 46 notes of the batch have an entry below. The 3 notes without an entry here
are covered in [`notes-uncited-8.md`](notes-uncited-8.md): `Index-derivative-census.md`, `Index-derivative-family.md`, `Index-derivative-orbits.md`.

Triage classes of the 43 entries, counted mechanically from the "Triage class" lines: Paper proof, not audited 24, Conditional 12, Lean-backed 3, Computation log 2, Heuristic or exploratory 1, Superseded 1.
The entries are the reader's; the coordinator spot-checked only the items listed in
`research/INVENTORY.md` §10.4. This is a triage (one first reading per note), not a proof audit.

---

## Entries

### Drop-shared-gaps.md (476 lines)
- **Kind:** proof note with an exact computer check (mixture).
- **Subject:** common divisors of the distances $g=x-y$, $h=y-z$ of successive first drops (first time an orbit falls below its start) with prescribed parity words; one worked family (lengths 19 then 8, divisor $31372=2\cdot506\cdot31$), a general gcd theorem, a nested-drop identity, and a counting inequality around a hypothetical cycle.
- **Main claims:**
  1. For two first-drop words $a,b$: $D_bV_ag-D_aU_bh=D_aC_b-D_bC_a$; if $\gcd(D_a,D_b)=1$ every positive integer solution is realized by two actual successive first drops (lines 61–93). [proved in note]
  2. Theorem §3: for a finite list of first-drop words (at least two distinct), the gcd of all successive distances at the $t$-th admissible start is $J\gcd(R,t-t_0)$ with $J,R$ explicit from the $D_i,C_i$ (lines 161–237). [proved in note; not checked in detail]
  3. Nested identity $g_H=a_Q(a_Pg_W-g_I)$ for an inner first drop inside an outer one (lines 259–306). [proved in note]
  4. "Cycle theorem" (4): in a hypothetical nontrivial integer cycle of the shortened map with minimum odd value $m$, the number $T$ of positions starting one of the words 11010, 11100, 1101100 satisfies $(15+\frac{3m+1}{m-1})T\ge\sum m/x>3m(N\ln2-s\ln3)$; for the two count pairs $j(72057431991,114208327604)$ and $m\ge2^{71}$ more than one odd visit in 24 starts such a word (lines 371–452). [proved in note; the corollary is conditional on $m\ge2^{71}$]
  5. $P_j^*=2^j-3$ only for $j=3,8$ among lengths with infinite odd-start families (lines 326–339). [sketch]
- **External inputs:** the hypothesis $m\ge2^{71}$ in claim 4 is the published verification limit (not named in the note); otherwise none.
- **Lean:** none found (Grep for the note name, `first drop`, `firstDrop`; `DropSum.lean` concerns the full-map sum of Drop-sum-decoder, not this note).
- **Manuscript:** not in the manuscript (the only "first drop" passage, line 189, is the unrelated $n=27$ lift remark).
- **Red flags:** none seen on a triage reading. Tested with my own script (`t_shared_gaps.py`): the orbit $50013247\to26703851\to22531375$ with lengths 19, 8 and gcd 31372; the offsets $C$ of $A,B,C$ and 1101100 (2507, 23, 19, 85); $\gcd(g,h)=\gcd(31372,t-381)$ for $t<2000$ on $x=74815+131072t$; the nested example from 25663; $3\cdot2^{71}(N\ln2/s-\ln3)=0.541743758\ldots>0.54174$ (thin margin, 5 digits) and $(F_0(4)+A(9))/24=0.53723<0.538$. The marking argument of §6 was re-read case by case and I found no missing case; the weight bounds $F(f)$, $A(l)$ were not re-derived.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — a self-contained cycle inequality (claim 4) and a general gcd theorem with intricate prime-by-prime bookkeeping; nothing in the manuscript or Lean depends on it.

### Drop-single-rigidity.md (431 lines)
- **Kind:** proof note with a numerical certificate (mixture).
- **Subject:** in a hypothetical nontrivial positive integer cycle, each odd start other than the minimum has a first-drop landing; the note bounds how far the landing tree can be from "perfect pairing" ($D=s-2n_1$, $n_1$ = number of destinations with exactly one odd start) and how often a cycle must have an unpaired or high odd visit.
- **Main claims:**
  1. Structural theorem (1): $4n_2+3n_3+2n_4\le3D$ and the number of odd starts with ordinary first-drop length 8 is $\le D$ (lines 20–29, 48–174); uses the tree identity of Drop-landing-tree (not in this batch) and $m\ge256$. [proved in note, relative to Drop-landing-tree]
  2. At $D=0$ some shared landing has exactly five odd starts forming $(110)^50$, with $x_1\equiv32763\pmod{65536}$ and gcd of the five distances dividing 40 (lines 207–294). [proved in note]
  3. Local restriction (4): a stretch of paired odd inputs avoids the exponent patterns $(2,\ge2)$ and $(1,(1,2)^r,1,\ge3)$, $r\le3$ (lines 176–205). [proved in note]
  4. Integer cycle theorem: if $m\ge2^{71}$ and $m\le4115s^2$ then $D+H_{11}>s/200$; with $s\ge2^{120}$, $D+H_{32}>s/400$; with $s\ge2^{300}$, $D+H_{64}>s/1000$ (lines 31–46, 296–415). [computational certificate plus paper argument; conditional]
- **External inputs:** $m\ge2^{71}$ (verification limit, hypothesis); $m\le4115s^2$ is quoted from Cycle-product-band §3 and is said to hold only for $s\le2^{16384}$; window method imported from Drop-cycle-dichotomy §§3–5; tree identity from Drop-landing-tree.
- **Lean:** none found (Grep for the note name, `single`, `landing`, `first drop`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Re-derived by hand the algebra of §2 (inequality (3), $1-K\delta\ge(6-K)c$, $(3R+1)c-(1-A)R-\delta=((2-11\delta)R+1-6\delta)/2$) and the constants $A<10/17$, $1/6<\log_2(9/8)<\delta<3/17$ at $m\ge256$; re-ran `experiments/drop_single_rigidity.py` (1.7 s, all assertions pass, prints the three rows). §§4–5 not checked in detail. The theorem is a necessary condition on a hypothetical cycle; line 45 says explicitly that perfect pairing is not excluded.
- **Triage class:** Conditional ($m\ge2^{71}$; $m\le4115s^2$ from Cycle-product-band; unaudited notes Drop-landing-tree and Drop-cycle-dichotomy; a script certificate).
- **Priority for a full audit:** medium — long chain of cited notes and a counting certificate; not used by the manuscript or Lean.

### Drop-spine-crt.md (205 lines)
- **Kind:** proof note with an exact enumeration (mixture).
- **Subject:** for a hypothetical integer cycle in a restricted class (no two incoming first-drop distances at one landing both even or both divisible by three; every odd-to-odd halving count at most 4), the nested "complex block" tree of Drop-overlap-avoidance forces residues of the minimum modulo powers of 2 and of 3; a line of $J$ unbranched levels then forces large $m$ and $s$.
- **Main claims:**
  1. In that class the simple-child counts on the first levels are forced: $Q_j=\lfloor j/g\rfloor$, $b_j\le4$, $g=\log_2(9/8)$, for $j\le21$ (lines 60–117). [proved in note, relative to the tree theorem of Drop-overlap-avoidance]
  2. Two-sided CRT recursion (2): each level multiplies the modulus of $m$ by $LT$ and gives a necessary residue class (lines 119–149). [proved in note]
  3. Table §1: $J=7$ (any order) forces $m>2^{96}$, $s>2^{49}$ ($s>2^{94}$ for a whole line); $J=10$, $S$ last: $m>2^{149}$, $s>2^{74}$; $J=21$ with $p_j\in\{1,2\}$: $m>2^{340}$, $s>2^{171}$ (lines 42–58, 168–198). [computational: exhaustive enumeration of 8,000,000 / 6,250,000 / 2,097,152 paths]
- **External inputs:** none beyond the tree theorem of Drop-overlap-avoidance §§1, 2, 4 (not in this batch, unaudited).
- **Lean:** none found (Grep for the note name, `spine`, `complex block`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked: $b_j=\lfloor j/g\rfloor-\lfloor(j-1)/g\rfloor-2$ gives 3 exactly at $j=1,9,18$ for $j\le21$; re-ran `experiments/drop_spine_crt.py` (9 s; prints the three path counts and bounds with exponents 96/49/94, 149/74/145, 340/171/335 as in the table). The enumeration logic of the script was not read. The note states (line 57) that no bound excludes unbounded periods; conclusions concern only the restricted class.
- **Triage class:** Paper proof, not audited (restricted-class necessary conditions; numerical table is a script result).
- **Priority for a full audit:** low — restricted class, depends on an unaudited note, not used elsewhere.

### Drop-spine-primes.md (430 lines)
- **Kind:** proof note with a finite-state certificate (mixture).
- **Subject:** in the nested-block ("spine") rational cycles of Drop-spine-spacing, whether two first-drop distances at a common landing must share the prime 5 (yes for restricted placements, at a positive proportion of levels) and whether all of 2, 3, 5, 7, 11 can be avoided (yes, on positive **rational** cycles, for infinitely many periods).
- **Main claims:**
  1. Count-only test at 5: number of matching distances at level $i$ is formula (2); with $b=4$, $h=1$, placements $p\in\{1,2\}$ force two distances divisible by 5; proportion of such levels tends to $f/4$, $f=1/g-5$ (lines 60–110). [proved in note; equidistribution quoted]
  2. Theorem §3: closed residue assignments mod $5\cdot7\cdot11$ with at most one match per prime exist iff $q+n\equiv0\pmod4$; under $5\parallel D$, $\gcd(D,77)=1$ there are at least $4^{(n-18)/9}$ distinct positive rational cycles avoiding shared factors from $\{2,3,5,7,11\}$ (lines 114–238). [computational certificate (five checkpoint sets) plus paper argument]
  3. Explicit instance $n=67555442940169181$, $q=397560349370386783$ (lines 240–250). [computational]
  4. Theorem §5: infinitely many periods $s$ with exponentially many such rational cycles, $m\gg s$, peak $>2^{cs}m$; spacing inequality (4) can also be imposed, with reduced denominator $2^{N-O(\sqrt{N\log N})}$, so these cycles are nonintegral (lines 265–429). [sketch — §6 is a probabilistic argument that defers to Drop-spine-spacing §§4–5 and Drop-free-excursions §1]
- **External inputs:** equidistribution of irrational rotations (claim 1 proportion); otherwise none; relies on Drop-spine-spacing and Drop-free-excursions.
- **Lean:** none found (Grep for the note name, `spine`, `placement`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked: $D\bmod(25,7,11)=(20,2,9)$ and $q+n\equiv0\pmod4$ for the explicit pair; $2^{10}-9^3=295\equiv20\pmod{25}$, coprime to 77 (§5); re-ran `experiments/drop_spine_primes.py` (1 s; reproduces the five-row checkpoint table and "308 terminal triples"). §6 was read but not followed step by step (the constants $1600$, $3000u$, $A=200{,}000{,}000$ etc. are not checked). The note says explicitly that it constructs rational cycles and proves no integer cycle (lines 19–20, 279).
- **Triage class:** Paper proof, not audited (limitation result about rational cycles; §6 at sketch level).
- **Priority for a full audit:** low — a limitation/counterexample family for a heuristic test, not used by the manuscript.

### Drop-spine-spacing.md (428 lines)
- **Kind:** mixture: an exact finite example and an asymptotic existence theorem (probabilistic construction), written as a limitation result.
- **Subject:** whether a very high excursion forces two states that share so many future bits and past odd steps that they would have to be closer than $2^u3^v$; the note builds positive **rational** cycles (denominator $2^N-3^s$) with exponential peak that pass this pairwise spacing test at every pair.
- **Main claims:**
  1. Finite example ($N=23673$, $s=14936$, $34320<m<34321$, peak/min in $(2^{1816},2^{1817})$): every one of 280,193,628 pairs has $Q=|x-y|/(2^{v_2}3^{v_3})\ge1.0295$ (lines 34–105). [computational]
  2. Theorem §2: for infinitely many $s$, exponentially many distinct positive rational cycles of least odd period $s$ with $m\gg s$, peak $>2^{cs}m$, five or six starts at each shared landing, $|x-y|\ge\sqrt s\,P(x,y)$ for all pairs, reduced denominator of $N-O(\sqrt{N\log N})$ bits (lines 107–378). [proved in note at sketch density: geometry §3 is explicit; §§4–5 are a probabilistic union-bound argument with unspecified constants]
  3. Geometry §3: every proper nested block maps $u$ to $u<y<(9/8)u$; the first-drop landings are exactly as listed (lines 178–225). [proved in note]
- **External inputs:** the effective bound $|d\log_2 3-k|\gg d^{-40}$, quoted from Drop-free-excursions §1 (which in turn uses Drop-elementary-period §§2–3; a Padé-type integral argument with an implied constant and "sufficiently large $j$"); standard continued-fraction facts.
- **Lean:** none found (Grep for the note name, `spine`, `spacing`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen in the note itself. Unconfirmed concern (dependency, not an error found): the whole asymptotic theorem rests on the irrationality-measure bound with exponent 40 proved "elementarily" in two unaudited notes outside this batch; I only read its statement and proof outline (Drop-free-excursions lines 55–103), not its estimates. Re-ran `experiments/drop_spine_spacing.py` (5 s): reproduces minimum, denominator bits 23660, landing multiplicities {1: 7468, 5: 147, 6: 1122}, 237-bit longest match at (12620, 13682), minimum ratio 1.02959–1.02960 at (8, 32). The pair-probability argument (3) was read, not verified. The note states (lines 17, 420) that these returns are non-integral and that nothing excludes integer cycles.
- **Triage class:** Paper proof, not audited (limitation result; conditional on the exponent-40 bound of Drop-free-excursions / Drop-elementary-period).
- **Priority for a full audit:** medium — hub of the "spine" group (cited by Drop-spine-crt, Drop-spine-primes and others); the probabilistic part has not been checked by anyone; not used by the manuscript.

### Drop-stride-chains.md (287 lines)
- **Kind:** proof note plus exploratory statistics (mixture).
- **Subject:** which finite sets of primes divide the "stride" $D_s=2^{k_s}-3^s$, $k_s=\lceil s\log_2 3\rceil$, with $\gcd(s,k_s)=1$ ("primitive hits"); chains $p\to P(p)$ under the prime-index map are used as examples.
- **Main claims:**
  1. Lattice description of hits; hit density $1/N$; limiting fraction of hits with $\gcd(s,k_s)=g$ is $\zeta(2)^{-1}\prod_{\ell\mid N/g^2}\ell/(\ell+1)$ (lines 57–108). [proved in note; uses equidistribution of $\alpha s$; tail argument not checked in detail]
  2. $g(\mathcal P)=\operatorname{lcm}$ of pair values, so a set admits a primitive hit iff all pairs do (lines 110–129). [proved in note]
  3. Every finite clique extends to an infinite one; primes $q\equiv-1\pmod{24N}$ are common neighbours; graph diameter is 2 (lines 131–168). [proved in note; uses PNT in progressions and Drop-prime-boxes for the last remark]
  4. Debut/spacing certificate: a basis $(a,u),(b,v)$ of $L$ with errors $x,y\in(0,1)$, $x+y>1$ gives debut $a$ and next gaps $a$, $b$ or $a+b$ (lines 170–216). [proved in note]
  5. If $D_s=pP(p)$ exactly and $s$ is sufficiently large, both primes debut at $s$ or ($s,k_s$ even, $p$ debuts at $s/2$) (lines 218–248). [sketch; ineffective, uses PNT and a logarithmic bound from Drop-reset-height]
- **External inputs:** Weyl equidistribution, prime number theorem (in progressions), quadratic reciprocity; Drop-reset-height and Drop-prime-boxes (other notes).
- **Lean:** none found (Grep for the note name, `stride` — the Lean `stride` in `DropSum.lean` is a different quantity, $10\,\mathrm{revCarry}+2D$).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked with my own script (`t_stride.py`): the eight small rows of the table of §1 are the true first hits by brute force, with $k_s$ computed exactly; the two large rows satisfy the divisibility and $k=\lceil\alpha s\rceil$ (first-hit property not checked); 431 debuts at $s=49$. The note says the stride "need not divide any particular gap or return offset" and makes no cycle claim. §5 is explicitly exploratory statistics about prime indices.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary number theory about $2^k-3^s$ with no dynamical consequence drawn.

### Drop-suffix-decoder.md (602 lines)
- **Kind:** proof note (combinatorics of first-drop words, plus a sample-size analysis and one deterministic experiment).
- **Subject:** which shorter admissible first-drop words can end together with a longer one (same landing point), how many outer words contain a given ending, the gcd of the two distances to a common landing, and how many sampled endings are needed to read off earlier length spacings.
- **Main claims:**
  1. Theorem 1: a level-$i$ ending occurs inside an admissible level-$s$ word iff $h_i<h_s$, and then in exactly $W_{s-i}W_i$ outer words; product formula (2) for several endings; the indecomposable count $I_s$ (lines 73–141). [proved in note]
  2. Identity (8) $D_vf-V_PD_wg=D_wC_P+(V_P-U_P)C_w$ for two starts with a common landing, with attainment when $\gcd(D_v,D_w)=1$ (lines 143–217). [proved in note]
  3. Spacing formula (3) and the suffix decoder; error bound (4) $\le(1-P_{s,b})^B$ under an independence/uniformity **hypothesis** on samples; finite bound (5) (lines 221–347). [proved in note under the stated distributional hypothesis; relies on walk identities of Drop-ternary-phases §§3–4]
  4. Sample complexity $\Theta(m^{3/2}\log(1/\delta))$ and the exact thresholds 59 / 58 / not 57 for two spacings at 99% (lines 349–526). [proved in note with a numerical enclosure $0.07620<\eta<0.07626$ from a script; not checked in detail]
  5. One fixed deterministic trajectory (SHAKE256 seed): 17 of 17 two-spacing answers correct, one miss at $s=19$ explained (lines 528–572). [computational]
- **External inputs:** none (walk estimates come from Drop-ternary-phases and Drop-wedge-estimate, both in this batch; substitution lemma from Drop-internal-sampling).
- **Lean:** none found (Grep for the note name, `suffix`, `landing`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked with my own script (`t_suffix.py`): all the orbit examples (123/139→118, 219/247→209, 859→776 of length 26, the four rows of the gcd table, 379/427/481→361); $W_3=2$, $W_7=30$, $W_{10}=476$, $W_{12}=2652$, $W_{19}=1900470$; formula (1) by exhaustive enumeration for every $1\le i<s\le12$ (60 of 476 at $s=10$, $i=3$). The path-switching inequality of §3 and the limiting-law argument of §4 were read but not verified. The note says the sampling model "does not hold automatically on a specified deterministic path or a cycle" (lines 281–282).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — word combinatorics and a statistical decoder with no bearing on the manuscript's claims.

### Drop-sum-decoder.md (89 lines)
- **Kind:** proof note (short), with a Lean module and a script.
- **Subject:** the sum of all ordinary-map inputs along a first drop is affine on the parity class of its shortened word; its slope $L_w$, $2^kL_w=10R(w)+2D$ with $R$ the carry of the reversed word, determines the word, while the total itself can collide.
- **Main claims:**
  1. Telescoping identity $\Sigma_w(x)=5O+2s+2(x-d)$ and slope formula $2^kL_w=10R(w)+2D$ (lines 20–37). [proved in note; Lean]
  2. The reduced slope alone recovers $k$, then $s$ (using $1<2^k/3^s<6$ from First-drop-counts and $3^s\bmod5$), then every bit (lines 39–56). [proved in note; only the fixed-$(k,s)$ injectivity is in Lean]
  3. Exact description of all first-drop starts of a word by one congruence and prefix inequalities; no nonempty proper prefix is a suffix (lines 58–67). [proved in note]
  4. Adjacent exchange $u01v\leftrightarrow u10v$: $B(w)-B(z)=2^{|u|}3^{s_v}$, so for $D>1$ at most one of the two words closes integrally; $D=1$ only for $(k,s)=(2,1)$ (lines 77–82). [proved in note]
  5. Infinite family of equal sums from 8327 and 10043 (lines 5–18). [proved in note / computational]
- **External inputs:** none (the count range is from First-drop-counts, in this batch).
- **Lean:** `DropSum.lean`: `fullSum_eq` (claim 1, telescoping identity, with the hypothesis that the orbit follows the word), `fullSum_gap` (sum difference of two same-word lifts equals `stride w k` times the lift parameter), `revCarry_inj`, `stride_inj` (the stride determines the first $k$ bits **given equal odd counts**). These are the note's §2 and the fixed-$(k,s)$ part of §3; recovery of unknown $k,s$, §4 and §5 are not formalized, as the note itself says (line 86). The module does not name the note.
- **Manuscript:** not in the manuscript (Grep for `sum` of first drops, `DropSum`: no hit).
- **Red flags:** none seen on a triage reading. Checked with my own script: both table rows (sum 274162 at 8327 and 10043; slopes 4214/128 and 3494/128; common sum 7636020 at $t=1$), the Table-4 rows (11, 43, 23, 55 with sums 213, 803, 567, 1337, $R=58$, 76), and the algebra $(L_z-L_w)(b_w-b_z)=\tfrac56a_w$. I read the Lean statements but did not run Lean.
- **Triage class:** Lean-backed (`DropSum.fullSum_eq`, `fullSum_gap`, `stride_inj`) for §2 and fixed-count injectivity; the rest is a paper proof.
- **Priority for a full audit:** medium — a Lean module corresponds to it and the note's verification paragraph should be compared line by line with the Lean statements; mathematically elementary.

### Drop-switch-lifts.md (193 lines)
- **Kind:** proof note (asymptotic existence, Fourier argument) with a finite witness script.
- **Subject:** in the two-sided CRT sieve of Drop-spine-crt for the restricted "capped binary family", runs of "zero lifts" (levels at which the least representative of the candidate minimum does not change) can be arbitrarily long, so that sieve alone gives no uniform bound.
- **Main claims:**
  1. Each switch of a pair of placements $(1,2)\to(2,1)$ shifts the normalized CRT representative by a fixed amount $x_i+y_i$, independently of the others, with the tabulated affine data (lines 37–104). [proved in note]
  2. For every $1\le h\le D$, $\gg\log D$ indices are "bad" ($\|h(x_i+y_i)\|\ge\epsilon$) (lines 106–131). [proved in note; constants absolute but unspecified]
  3. Hence some switch vector gives least representative $m$ with $H_*^{-1/2}<m/M<3H_*^{-1/2}$ and a run of $\gg\log D$ zero lifts ending at depth $D$ (lines 133–164). [proved in note; not checked in detail]
  4. Finite witness at 670 levels: an 11,471-bit integer that is the least representative at five consecutive cuts (lines 166–192). [computational]
- **External inputs:** none; uses Drop-spine-crt (this batch), Drop-close-completions and Drop-overlap-avoidance (other batches).
- **Lean:** none found (Grep for the note name, `zero lift`, `switch`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked: the affine data of one switchable pair (left $(8192,59049,71225)$, change $+5760$; right $(33554432,4782969,32360285)$, change $-5598720$) by direct composition; $\log_2((3+1/4096)/2)=0.58508<0.586$; re-ran `experiments/drop_switch_lifts.py` (under 1 s, prints the five cuts 666–670). The Fourier/kernel step of §3 was not re-derived. The note states it "does not bound or construct integer cycles" (lines 19–21).
- **Triage class:** Paper proof, not audited (a limitation result about a sieve).
- **Priority for a full audit:** low — negative result about a heuristic sieve in a restricted family; not used elsewhere.

### Drop-ternary-phases.md (502 lines)
- **Kind:** proof note (word counting and a positive-random-walk limit theorem), with an exact-count script and a figure.
- **Subject:** statistics of infinite first-drop families at level $s$ (number of odd inputs): residue of the landing point modulo 3, probability that two successive gaps are both multiples of 3, and the frequency of at least four final halvings, as functions of the phase $h_s=\{s\log_23\}$.
- **Main claims:**
  1. Theorem 1: except $T_3=1/2$, $\operatorname{sign}(2T_s-1)=2(n_s-n_{s-1})-3$, where $T_s$ is the fraction of families landing at $2\bmod3$ (lines 87–107). [proved in note]
  2. Formula (1) for $\Pr(3\mid\gcd(g,f))$ for two successive drops at prescribed levels, in the limit over starts (lines 109–131). [proved in note]
  3. Limiting profile $T(h)=B(h)/H(h)$, formula (5), and Theorem 2: the probability in (1) has no limit as $s=t\to\infty$ (lines 133–232). [proved in note, given the walk estimate (2)]
  4. Theorem 3: the four-halving profile $R$ is strictly decreasing with a jump at every $h_s$; the set of subsequential limits of $R_s$ is perfect, nowhere dense, of Hausdorff dimension $\le1/2$ (lines 264–350). [proved in note; not checked in detail]
  5. Walk estimate (2): $H(1)=1/q$, $H(x)=O(1+x)$, local limit $u_n(v)=(H(v)+O_K(n^{-1/2}))/(\sqrt{2\pi pq}\,n^{3/2})$ (lines 352–417). [proved in note, sketch density; Wiener–Hopf factorization argument]
- **External inputs:** none claimed as needed ("self-contained specialization"); Vatutin–Wachtel and Terras cited for context; Stirling's formula; equidistribution.
- **Lean:** none found (Grep for the note name, `ternary phase`, `positive walk`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked with my own exact DP (`t_ternary.py`): the table of §1 (rows $s=1..8$) and Theorem 1 for all $s\le400$ (no violation besides the stated tie $s=3$); the values $47/270$ and $103/630$. The local limit theorem of §4 (induction on $M_n$, uniformity) is the step a full audit should check; I read it without verifying. The rigorous enclosures table (lines 246–249) is a script output not re-run. Scope statement (lines 494–496) is explicit that nothing here rules out a cycle.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — statistics of first-drop words; several other Drop notes quote its §§3–4 (Drop-suffix-decoder, Drop-wedge-estimate), which is the only reason to look at §4 closely.

### Drop-uncapped-lifts.md (118 lines)
- **Kind:** proof note (construction showing a limitation of a test), with a script of compressed witnesses.
- **Subject:** in a **relaxed** version of the two-sided exterior test of Drop-spine-crt / Drop-middle-interval (one unbounded closing exponent at the root, no avoidance at three there), for every $J$ there are exteriors on which all $J$ successive paired lifts are zero.
- **Main claims:**
  1. With $m=2^{L+2}-1$, $L=Pk-1$, $P=2\cdot3^D$, and the closing exponent fixed by congruence (1), the candidate $m$ is the least representative at every cut; slope margins can be imposed by irrational rotation (lines 22–67). [proved in note, sketch density]
  2. One pair of total counts passes the relaxed real interval $5z/9<zB<K$, $K=5-4(8/9)^5$, at every cut (lines 69–109). [sketch]
  3. Witnesses for $J=1,4,12$ (e.g. $L=233331154609954337$, $e=136489975696793620$) (lines 63–67). [computational]
- **External inputs:** none (irrational rotation density; 2 is a primitive root modulo powers of 3).
- **Lean:** none found (Grep for the note name, `uncapped`, `zero lift`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked by hand: $S^i(m)+1=3^i2^{L+2-i}$ for $m=2^{L+2}-1$; invariance of $(5/9,K)$ under the recursion at $b_j=4$ (the upper endpoint maps exactly to $K$). Script not re-run. The note says (lines 18–20) that this is neither an integer nor a rational cycle construction and does not obstruct bounds under the full hypotheses.
- **Triage class:** Heuristic or exploratory (a limitation of a relaxed test; argument at sketch level).
- **Priority for a full audit:** low — superseded in scope by Drop-switch-lifts, which treats the capped family; not used elsewhere.

### Drop-wedge-estimate.md (441 lines)
- **Kind:** proof note (pure probability: two ordered random walks killed in a wedge); no script.
- **Subject:** sharp size of the jumps of the limiting four-halving probability $R$ of Drop-ternary-phases: $R(h_s)-R(h_s+)=s^{-5/2}(\kappa_R(h_s)+o(1))$ with $\kappa_R$ bounded above and below.
- **Main claims:**
  1. Bound (2): $0\le D_m(x,y)\le C(1+y)^4m^{-5/2}$ for $D_m=u_m(x)H(y)-u_m(y)H(x)$ (lines 50–56, 131–260). [proved in note; not checked in detail]
  2. Asymptotic (3): $m^{5/2}D_m(x,y)\to V(x,y)/(2A\mu^2\sqrt{2\pi pq})$ uniformly on bounded compatible pairs, $V>0$ (lines 58–67, 262–359). [proved in note; not checked in detail]
  3. Record bound (4) $t\le\mu H(t)\le t+A$ and harmonicity (5) of $H$ for the reversed walk (lines 69–106). [proved in note]
  4. Local estimate (13) for $u_m(z)$ on $0<z\le C_0\sqrt m$ via cyclic rotations and Hoeffding (lines 262–312). [proved in note; not checked in detail]
  5. Jump formula (16)–(17) and conclusion (1) (lines 361–436). [proved in note, given 1–4]
- **External inputs:** Hoeffding's inequality, Stirling's formula; otherwise self-contained (uses Drop-ternary-phases for notation and its §4 estimate in the last display).
- **Lean:** none found (Grep for the note name, `wedge`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked by hand: mean zero and variance $A$ of the step law; third moment $A(1-A)$ of the reversed increment; harmonicity of $v(x,y)=xy(y-x)(x+y-1+A)$ (the one-step mean changes of $xy^3-x^3y$ and $xy^2-x^2y$ are $A(1-A)(x-y)$ and $A(x-y)$, which cancel with the coefficient $A-1$). The survival bound (10), the moment bound (11) and the limit interchange of §5 were read only. All statements concern the distribution over word families, not orbits (lines 438–440).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a probabilistic refinement with no consequence for integer orbits; Drop-suffix-decoder quotes only its record bound (4).

### Drop-weighted-prime.md (289 lines)
- **Kind:** proof note (conditional theorem about a hypothetical cycle) with a rational-arithmetic checker.
- **Subject:** for a hypothetical positive integer cycle with minimum $m\ge2^{71}$ and counts $(S,N)=j(72057431991,114208327604)$, many first drops starting in the band $[m,a)$, $a=\lfloor(4m-1)/3\rfloor$, must land at a common band entry, and all band entries are $3\bmod4$, so those distances share the factor 4.
- **Main claims:**
  1. Every band visit is $3\bmod4$ (lines 31–35). [proved in note]
  2. Band fraction $f>0.001425$ and at least one band landing with two band starts (§§1–2, lines 43–111). [proved in note with rational log bounds]
  3. $f>0.0527$ via an entropy/coding argument adapted from Cycle-excursion-cost §§1–3 with new parameters ($U=0.15058$ from a script) (§3, lines 113–215). [sketch plus computational; the coding argument is described, its constants come from the cited note and checker]
  4. Theorem: $\#\{y<a:K_y\ge2\}>S/15000$ and $\sum_{y<a}(K_y-1)_+>S/151$ (lines 17–29, 217–277). [proved in note, given claim 3]
- **External inputs:** $m\ge2^{71}$ (verification limit) and the specific count pair, both hypotheses; Cycle-excursion-cost (not in this batch) and Drop-landing-tree §5 for the phase grid.
- **Lean:** none found (Grep for the note name, `band`, `weighted`).
- **Manuscript:** not in the manuscript. The count pair $(114208327604,72057431991)$ appears there (around line 471) in another context.
- **Red flags:** none seen on a triage reading; two final margins are thin. Checked by hand/with Python: $3\cdot2^{71}\mu>0.54174$; bound (2) $=0.721351<0.72136$; $0<665\alpha-1054<0.000063$; $12\alpha-19<0.01956$; $485-306\alpha=0.001475$; from (4),(5) $f>0.0528$; then $(0.0527-0.01956)/5=0.006628>1/151=0.006623$ and $(0.0527-0.01956-0.007375)/385.01=1/14943>1/15000$ (both hold, with about 0.1% and 0.4% to spare). Re-ran `experiments/drop_weighted_prime.py` (1 s; prints density $>527/10000$ and 4,803,829 / 477,201,537). The coding argument of §3 was not verified; it carries the theorem. The note says (lines 39–41) that the result is conditional and does not prove such a cycle exists.
- **Triage class:** Conditional ($m\ge2^{71}$, a specific count pair, and the coding bound of the unaudited Cycle-excursion-cost).
- **Priority for a full audit:** medium — a quantitative conditional theorem with thin margins resting on an unaudited entropy argument; not used by the manuscript.

### Drop-weighted-rank.md (117 lines)
- **Kind:** proof note (short, self-contained integer argument) with a checker.
- **Subject:** for integer sequences $Ux_{i+1}=Vx_i+71225+5760e_i$ ($U=8192$, $V=59049$, $e_i\in\{0,1\}$, the left-boundary recurrence of the paired placements of Drop-switch-lifts), small starting value forces the difference matrix $D_{t,i}=e_{t+i+1}-e_{t+i}$ to have nearly full rank.
- **Main claims:**
  1. Under (1) ($8LH(m+2)\lambda^{L-1}<U^R$ and $6m\lambda^R>LHU^{L-1}$) no nonzero integer vector of sup norm $\le H$ lies in the kernel of $D$ (lines 33–82). [proved in note]
  2. Theorem: for $m\le2^{59L}$, $R=5L$: $\operatorname{rank}_{\mathbb Q}D\ge L\log(2^L+1)/\log(L2^L+1)>L-\log_2L$; at $L=64$, rank $\ge59$, and full rank with $R=6L$ (lines 20–31, 84–102). [proved in note; the $L=64$ instances also by script]
  3. Example schedule (interleaved periods 13 and 17) of rank exactly 57 with no repeated 64-level window, excluded for $m\le2^{3776}$ (lines 104–116). [computational]
- **External inputs:** none (Gauss's lemma, Hadamard's inequality).
- **Lean:** none found (Grep for the note name, `59049`, `71225`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen. I followed the kernel argument step by step at triage depth ($U^R\mid Z_0$; factor $UX-V$ removed by Gauss's lemma with coefficient bound $H/(V-U)$; common amplitude $\beta$; $|W(\lambda)|\ge U^{-(L-1)}$) and found each step justified; the verification that $H=2^L$, $R=5L$ satisfy (1) for all $L$ was not re-done. $64\cdot64/70=58.5$ gives rank $\ge59$. Re-ran `experiments/drop_weighted_rank.py` (prints rank $\ge59$ at 384 pairs, full rank at 448, example rank 57). The note says it is a necessary condition for a prescribed schedule, "not an integer trajectory" (lines 114–115).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary and apparently sound; applies only inside the restricted paired-placement family.

### Drop-weighted-windows.md (161 lines)
- **Kind:** proof note (necessary conditions in a restricted class) with a checker.
- **Subject:** for a hypothetical integer cycle under the "capped tree" hypotheses (no shared factor 2 or 3 at a common landing, exponents $\le4$, single line of complex children), integer-weighted combinations of the left/right boundary values of several windows give divisibility constraints even when the windows are not identical.
- **Main claims:**
  1. If $\sum w_iP_i=0$ then $\sum w_iu_i$ is divisible by the smallest $A_i$ in the support (and the analogue on the right) (lines 12–52). [proved in note]
  2. Theorem §2: for $L\ge32$, $m\le2^{L/2}$ and a line of $4L$ levels, at least $\lceil(3L+1)/2\rceil$ windows have all subset sums of $P_i$ (or $R_i$) distinct (lines 54–86). [proved in note, using an estimate quoted from Drop-zero-lifts §2]
  3. Paired placements: under (2) no nonzero weights $|w_i|\le6$ make $\sum w_ie_{i+t}$ constant in $t$; rank consequence $q\ge r\ln7/\ln(6r+1)$ (lines 88–140). [proved in note]
  4. Example of four 256-pair words with $A+B=C+D$ and no repeated 64-level window, excluded for $m\le2^{900}$ (lines 142–158). [computational]
- **External inputs:** none; depends on Drop-zero-lifts §2 (this batch), Drop-switch-lifts (this batch), and the tree theorem of Drop-overlap-avoidance (other batch).
- **Lean:** none found (Grep for the note name, `weighted`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked: $d_{i+1}>7d_i$ from $\lambda-7=0.208$ and $d_i>(\lambda-1)4096$; re-ran `experiments/drop_weighted_windows.py` (prints "30 layers, 900 compositions", "excluded through m = 2^900 for this schedule"). Superseded in strength for the paired family by Drop-weighted-rank (which says so, line 28). Line 139: "does not exclude high-rank schedules".
- **Triage class:** Paper proof, not audited (restricted-class necessary conditions).
- **Priority for a full audit:** low.

### Drop-word-insertion.md (241 lines)
- **Kind:** proof note with an exact checker (worked classification at one length).
- **Subject:** every first-drop ("first crossing") word of ordinary length 19 is obtained by inserting a length-8 word into a length-11 word or conversely; comparing fixed points modulo $23$ and $83$ ($2^{12}-3^7=1909=23\cdot83$) singles out the family of 1087 as the only one whose gap is always divisible by 23.
- **Main claims:**
  1. Lemma: every first crossing of ordinary length $>6$ contains 11010, 11100 or 1101100; deletion theorem for $\delta_s>\delta_4$ (lines 67–98). [proved in note]
  2. Insertion criterion at an internal cut (lines 100–108). [proved in note]
  3. Identity (1) $D_BC_I-C_BD_I=2^{|u|}3^{s(v)}(D_BC_A-D_AC_{vu})$ and the prime test (2) (lines 110–138). [proved in note]
  4. At length 19 exactly one of the 30 families (word 111111000100, start 1087) has $23\mid g$; none has $83\mid g$; the family is 8th in order, $x=1087+4096t$, $g=23(22+83t)$ (lines 140–207). [proved in note plus exact enumeration]
  5. Rank relation $j_8=4j_{11}-6$ for the inner drops (lines 209–234). [proved in note]
- **External inputs:** none.
- **Lean:** none found (Grep for the note name, `insertion`, `first crossing`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen on a triage reading. Checked with my own script: the orbit of 1087 (19 operations to 581, word 111111000100); the seven earlier length-19 starts 231, 383, 463, 615, 879, 935, 1019; the table of $D_w$, $C_w$ and least starts of $A_1,A_2,B_1,B_2,B_3$; $C_{0100111}=358$ and $47\cdot19-5\cdot358=-897=-39\cdot23$; $221\cdot2507\equiv1087\pmod{4096}$; 30 distinct length-19 words among odd starts below 300,000; the §5 formulas for $t=0,1,2$. The prime-index coincidences (lines 202–207) are presented as observations, with "no general equality" claimed.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a worked finite classification; cited only by Drop-shared-gaps and Drop-suffix-decoder for the parity-lift/slope facts.

### Drop-zero-lifts.md (237 lines)
- **Kind:** proof note (asymptotic necessary condition in a restricted class); no script.
- **Subject:** in the restricted class of hypothetical integer cycles of Drop-spine-crt (no shared factor 2 or 3 at a common landing, exponents $\le4$, single line of complex blocks), once the CRT modulus exceeds the minimum every further lift is zero; the note shows no local rule of fixed radius on the simple-child counts can choose the placements along a long line.
- **Main claims:**
  1. Joint spacing estimate (4): two stretches of $L$ levels with identical counts and placements starting after depths $i<j$ force $L<0.30j+0.124\log_2m+0.5$ (lines 55–136). [proved in note, given the exterior estimates of Drop-spine-crt §2]
  2. Window argument: under (6) with a large convergent denominator $q$ of $1/g$, some two levels have identical radius-$\lfloor q/100\rfloor$ count windows but different placements (lines 138–189). [proved in note]
  3. Theorem: for sufficiently large $m$, a line reaching depth $D=\lceil\log_2m\rceil$ ends, branches, or shows such a conflict within $O(D^{40})$ levels; on a whole line the conflict has radius $\gg s^{1/40}$ (lines 37–53, 191–231). [proved in note; ineffective ("sufficiently large"), conditional on the exponent-40 bound]
- **External inputs:** the effective bound $|a\log_23-b|\gg a^{-40}$ from Drop-free-excursions §1 / Drop-elementary-period (other batch, unaudited); tree theorem of Drop-overlap-avoidance.
- **Lean:** none found (Grep for the note name, `zero lift`).
- **Manuscript:** not in the manuscript.
- **Red flags:** none seen in the note. Checked the constants: from (2), (3) and $k+\alpha d>16.23L-6$ one gets $L<0.2976j+0.1232\log_2m+0.44$, consistent with (4); the final contradiction $0.47q\le L<0.4602q+0.5$. Unconfirmed concern (dependency): as for Drop-spine-spacing, everything quantitative rests on the exponent-40 irrationality bound of two notes outside this batch. The note states (lines 51–53, 233–236) that it gives no upper bound on zero lifts and does not exclude single-line integer cycles.
- **Triage class:** Conditional (exponent-40 bound of Drop-free-excursions / Drop-elementary-period; tree theorem of Drop-overlap-avoidance).
- **Priority for a full audit:** low — ineffective restricted-class statement; quoted by Drop-weighted-windows for its §2 estimate.

### Dual-sum-bounds.md (77 lines)
- **Kind:** proof note (Fourier estimate with explicit constants), with checked inequalities in `dual_sum.py`.
- **Subject:** quantitative version of the Dual-sum theorem: how long a height-capped first-contraction word must be before every pair of carries $(B,R)\bmod m$ occurs among the swap variants.
- **Main claims:**
  1. For fixed $H>3$, $k\ge C_H\log(2m)\log\log(3m)$ (with $k=1+\lfloor s\log_23\rfloor$) suffices for all $m^2$ pairs to occur, $m$ coprime to 6 (lines 5, 9–53). [proved in note; not checked in detail]
  2. Injectivity of the integer error map on a window of $L\gg\log(2m)$ swaps (lines 27–36). [proved in note]
  3. At $H=9/2$: $k\ge114{,}208{,}327{,}604$ suffices for all $m\le10^{7100}$ coprime to 6, with $E=1{,}147{,}971$, $C=153$, $L=15000$, $p=2{,}750{,}000$ (lines 55–74). [proved in note with constants checked by script]
- **External inputs:** none (Hölder, finite Fourier inversion).
- **Lean:** none found for this note (Grep for the note name; `DualSum.lean` covers only identities of Dual-sum §1).
- **Manuscript:** not in the manuscript by name; the cited note Endpoint-defect mentions it (line found by Grep) — as related work, not as an input, as far as I could see.
- **Red flags:** none seen on a triage reading. Checked by hand/Python: the four integer rows annihilate $(1,r,rt)$ and its inverse for ratios $4/3$, $8/9$; $E=3(204^2+295^2+504^2)=1147971$; $14998\log_{10}3=7155.9>7102.2$; $p\cdot3.14^2/(2E)=11.81$ and $e^{11.8}>120000$; $\lfloor11(k-2)/30\rfloor=41{,}876{,}386{,}787>pL=41{,}250{,}000{,}000$; determinant factors $4^2-9=7$, $4^3-81=-17$. The constant $C=153$ and the claim that every window of 11 sites contains both gap types were read, not re-derived. Scope paragraph (line 76) is explicit: a statement about prescribed words, no assertion about integer cycles.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a freedom (non-obstruction) result about candidate words.

### Dual-sum.md (108 lines)
- **Kind:** proof note with a Lean module for the identities and an exact finite enumeration.
- **Subject:** a parity word and its reversal have the same closed-orbit totals; exact denominators of those totals; with every prefix multiplier capped by $H$, exactly one word at $H=3$ and complete freedom of both carries modulo any fixed $m$ coprime to 6 for $H>3$.
- **Main claims:**
  1. $T=2O+s$, $U=5O+2s$, $T(w)=T(\mathrm{rev}\,w)$, $U(w)=U(\mathrm{rev}\,w)$ for the rational loops (lines 16–29). [proved in note; Lean in cleared-denominator form]
  2. $\operatorname{den}(T)=D/\gcd(D,BR)=d_fd_r/\gcd(D,d_fd_r)$, $\operatorname{den}(U)=D/\gcd(D,5BR)$ (lines 31–39). [proved in note; the congruence $2^{k-1}DO\equiv BR$ is in Lean, the denominator consequences are not]
  3. Theorem §2: at $H=3$ one word per $s$; for fixed $H>3$ and $m$ coprime to 6, all $m^2$ pairs $(B,R)\bmod m$ occur for large $s$ (lines 51–77). [proved in note]
  4. §3: for any finite set $P$ of primes $\ge5$ and a fresh prime $q$, arbitrarily long primitive words pass both integrality tests at $P$ and fail at $q$ (lines 79–89). [proved in note]
  5. §4: at $(k,s)=(65,41)$ none of the $2^{23}$ words of the height band $H=9/2$ closes integrally (lines 91–107). [computational]
- **External inputs:** none.
- **Lean:** `DualSum.lean`: `state_eq`, `marked_eq`, `product_mod` (for the numerator orbit with scale $D$ starting at $C$: $D\mid2^n\cdot\mathrm{marked}-2\,C\,\mathrm{revCarry}$, the note's "scaled marked-sum congruence"), `dual_telescoping`, `reverse_sum_eq` (equal marked sums for a forward and a backward sequence that both return, $d\ne0$). These are ingredients of claims 1–2, stated for abstract integer sequences satisfying the cleared recurrences; the denominators formulas, the theorem of §2 and §§3–4 are paper/computation only, as the note says (line 49).
- **Manuscript:** not in the manuscript (Grep for `reversal`, `Dual-sum`: no hit naming it).
- **Red flags:** none seen on a triage reading. Checked with my own script: all three table rows ($D,B,R$, $d_f,d_r$, $T$, $U$, reversal invariance, both denominator formulas); for the displayed 65-bit word: $D=19\cdot29\cdot17021\cdot44835377399$, $B$, $R$ as printed, residues 0, 0 mod 551 and 12188, 10693 mod 17021, $\gcd(D,B)=\gcd(D,R)=551$, maximal prefix multiplier $4.389\le9/2$. The exhaustive statement over $2^{23}$ words was not re-run. Line 5 and line 89 state the scope (rational loops and candidate words; the words vary with the prime set).
- **Triage class:** Lean-backed (`DualSum.product_mod`, `dual_telescoping`, `reverse_sum_eq`) for the identities of §1; the remainder is a paper proof.
- **Priority for a full audit:** medium — has a Lean module whose statements should be compared with §1 in a full audit; cited by Finite-band and Ordered-sums.

### Endpoint-suffix-extension.md (94 lines)
- **Kind:** mixture: a symbolic existence construction with an exact checker, and a short threshold lemma.
- **Subject:** extends the cited note Endpoint-defect at the counts $n=10439860591$, $s=6586818670$, pair $x=2^{66}-1$, $y=x+1$: a symbolic first-contraction word whose carry equation holds modulo a 16,212-bit modulus although the true orbit of $x$ leaves the word at step 246; and a threshold beyond which boundary congruences would force exact equality.
- **Main claims:**
  1. A genuine reverse suffix from $y$ of 23,263 steps (10,000 odd inversions, 7,480-bit ancestor) with all proper forward prefixes expanding (lines 7–36). [computational, exact replay]
  2. There exists a symbolic word with the prescribed excursion spacing whose carry equation holds modulo $M2^{245}3^{10000}$ (16,212 bits), yet the true start drops at step 246 (lines 38–51). [proved in note, reusing the Fourier argument of Endpoint-defect; existence only, no specific word constructed]
  3. Threshold lemma: for any first-contraction word at these counts and $0<x<120.23\cdot2^{60}$, $0\le e<1.12\cdot10^9$, a carry equation holding modulo $M2^k3^b$ with $2^k3^b\ge2^{n-84}$ holds exactly (lines 53–72). [proved in note]
- **External inputs:** none for the lemma itself; the constants $120.23\cdot2^{60}$ and $1.12\cdot10^9$ come from Open-prefix / Shared-lifts (which rest on the $2^{71}$ verification limit); Endpoint-defect's Fourier argument (cited note, audited in notes-cited-1).
- **Lean:** the note cites "the existing realize_endpoint lemma" and a "generic bounded-displacement realization lemma" (`EndpointDefect.lean`; Grep finds `EndpointDefect` module); these are ingredients (realization from exact equality), not the numeric threshold or the suffix construction, which the note says are "not Lean verified" (line 86).
- **Manuscript:** not in the manuscript (Grep for `16,212`, `n-84`: no hit). The cited note Precision-budget says it "strengthens" this note.
- **Red flags:** none seen on a triage reading. Checked: $\lambda=n\ln2-s\ln3=1.0123\cdot10^{-11}$, so $\lambda\cdot120.23\cdot2^{60}+1.12\cdot10^9=2.52\cdot10^9<2^{32}$; $\log_2(s3^{s-1})=n+31.03<n+32$; $\log_2M=116.84>116$; $116.84+245+10000\log_23=16211.5$ (16,212 bits); $2M\,287^{20000}<289^{20000}$ (exact integers); re-ran `experiments/endpoint_suffix_extension.py` (under 1 s): output identical to the stored results file. Line 5: "It is not a counterexample to Collatz"; line 87: "Neither general cycle exclusion nor escape follows."
- **Triage class:** Superseded (by Precision-budget, a cited note already audited, which states that it strengthens this note); otherwise a paper proof with exact checks.
- **Priority for a full audit:** low — its content is carried forward by Precision-budget; the threshold lemma is three lines and checks out.

### Entropy-bridge.md (54 lines)
- **Kind:** short proof resting on a large rational-arithmetic certificate.
- **Subject:** an upper bound on the minimum of any positive cycle of the shortened map in terms of its period $n$: $m<n^{5/2}$ whenever $4096\le\log_2n\le4\cdot10^6$, from rational approximations to $\log_32$ at each scale.
- **Main claims:**
  1. For each row $(j,h-3,h)$ of the certificate there is a reduced fraction $x/y$ with $2^{h-1}\le y<2^h$, $|\log_32-x/y|<2/y^2$, $2h\le3j$; then for $j\le\log_2n\le h-3$, $n\log_32-s\ge1/(2y)$ and hence $m<n^{5/2}$ (lines 9–24). [proved in note, given the certificate]
  2. The certificate: 18 rows covering $4096\le L\le4{,}000{,}065$ without gaps, with $\log_32$ enclosed to $10^{-2440000}$ by binary splitting (lines 26–39). [computational, not kernel-checked]
  3. Application: an aligned cluster of $N\ge n/8192$ starts with $M<5m$, $W\le0.390$ is impossible for $L>4096$ (lines 41–53). [sketch, in the notation of Ordered-sums §§2–3]
- **External inputs:** none (the note stresses "no prior verification of Collatz"); Ordered-sums for the application.
- **Lean:** none found (Grep for the note name, `n^(5/2)`, `entropy_cf`; `Entropy.lean` is a different statement — not checked against this note beyond its header).
- **Manuscript:** not in the manuscript. Used by the uncited notes Escape-time, Nine-signs, Dilated-sums, Dilated-triples.
- **Red flags:** none seen in the argument. I followed claim 1 step by step: $y\ge4n$ gives $x/y\ne s/n$ and $2n/y^2\le1/(2y)$; $\ln3>1$; $\sum\ln(1+1/(3x_i))<n/(3m)$; so $m<\tfrac23yn<n^{5/2}$. Checked the stored output `entropy_cf_results.txt`: 18 rows, contiguous from 4096 to 4000065, each with second entry $=h-3$ and $2h\le3j$; $\gamma=39\beta-14=0.3938\in(0.390,0.394)$; $0.394(2.5L+13)+39<L-13$ at $L=4096$ with slope $0.985<1$. The certificate itself (2.44-million-digit enclosure, the 18 fractions) is the unverified part; a re-run was started and its outcome is recorded in the summary at the top of this file.
- **Triage class:** Conditional (on the unreplicated computation `experiments/entropy_cf.py`; no external theorem).
- **Priority for a full audit:** high — an unconditional-looking height bound over a huge range of periods that four other notes quote, resting on one large computation.

### Entropy-height-and-arithmetic-clocks.md (102 lines)
- **Kind:** mixture: proof note (source of two manuscript theorems), further short proofs, and an exact finite enumeration.
- **Subject:** the full four-colour coding of $E_2=\mathbb Z_2[\omega]$, Hausdorff dimension of a binary-itinerary fiber, the "critical dimension" theorem for rational states, exact 2- and 3-adic valuation "clocks" for the three transverse coordinates $b,a,a-b$, and a necessary-condition sieve for multicolour periodic points.
- **Main claims:**
  1. Each coloured prefix of length $k$ is one residue class mod $2^k$; $\dim_HX_w=\liminf_k(s_k/k)\log_23$ (lines 5–21). [proved in note; Lean]
  2. If $\dim_HX_w<1$, every rational point of $X_w$ has an eventually periodic orbit (lines 23–35). [proved in note; Lean]
  3. Uniform cardinality bound: a subcritical fiber contains at most $(2\lfloor C\rfloor+1)^2$ integer points, $C=1/(2(1-e^{-\eta}))$ (lines 37–39). [proved in note, briefly]
  4. Valuation clocks: for off-axis integer states $v_2(x_j)$ equals the number of steps before the next nonzero colour $\ne j$; on off-axis periodic orbits $v_3(x_j)$ equals the number of colour-$j$ steps since the last other nonzero colour (lines 43–63). [proved in note]
  5. Cycle sieve $M\max(l_{(3)},l_{(1)}+l_{(2)})\le H_i$ at every phase, and the table for $(k,s)=(3,2),(5,3),(8,5),(11,7)$ (lines 65–89). [proved in note; table computational]
- **External inputs:** none needed (Bernstein–Lagarias, Kionke, Monks–Yazinski cited as background); mass distribution principle.
- **Lean:** claims 1–2 correspond to manuscript theorems `thm:fiberdim` and `thm:subcritical`: `E2Coding.padicCode_prefix_eq_iff` (prefix = residue class), `FiberDimension.dimH_binaryFiber_eq_liminf`, `CriticalRational.rational_point_lowerExponent_repeat`, `no_rational_state_of_lowerExponent_lt_one_aperiodic`, `one_le_lowerExponent_of_rational_no_repeat`. These are the note's statements in the encodings described in INVENTORY §2 ($\mathbb Z_2\times\mathbb Z_2$, rational pairs with odd denominators). Claims 3–5: none found (Grep for `transverse`, `clock`, `cardinality` in the dimension modules; `LabelPermutations.lean` treats the §6 relabeling question).
- **Manuscript:** claims 1–2 are manuscript lines 270–298 (`thm:fiberdim`, `thm:subcritical`) and the Haar remark at 298; the integral counts of the table agree with `tab:counts` (lines 159–175: 18, 0, 96, 0 multicolour points). Claims 3–5 (cardinality bound, valuation clocks, sieve) are not in the manuscript. §6 is superseded by manuscript §8 (as the note's own follow-up line says).
- **Red flags:** none seen. Checked by hand: the coordinate table for the three colours gives $x_j\mapsto x_j/2$, $3x_j/2$ or $(3x_j\pm1)/2$ exactly as stated, and $x_j$ is odd iff the current colour is nonzero and $\ne j$; a positive integer coordinate difference between two points with the same binary itinerary stays positive (corrections $|e|\le2$, parity forces $|e|\le1$ at $\delta=1$), which is the injectivity used in claim 3; the three functionals take values in $\{0,\pm1\}$ on the unit corrections (claim 5). Re-ran `experiments/entropy_clocks.py` (24 s): reproduces all four table rows (18/18/18/18/18; 240/60/60/60/0; 13440/10848/10752/10752/96; 720720/580074/550110/550110/0). The note says the counted points are "marked points, not primitive cycles" (line 88) and that nothing here excludes scalar cycles (line 101).
- **Triage class:** Lean-backed (`FiberDimension.dimH_binaryFiber_eq_liminf`, `CriticalRational.rational_point_lowerExponent_repeat`, `no_rational_state_of_lowerExponent_lt_one_aperiodic`) for §§1–2; §§3–5 are short paper proofs plus an enumeration.
- **Priority for a full audit:** medium — it is the source note of two manuscript theorems (already audited there); the valuation-clock and sieve sections are elementary and unused elsewhere.

### Escape-time.md (73 lines)
- **Kind:** proof note (short, assembling results of several other notes) with a script for the numerical margins.
- **Subject:** a deadline for any trajectory of the shortened map (not only a cycle): for every integer $m\ge2^{16384}$, a trajectory started anywhere in $[m,4.499999m]$ leaves that interval within $2^{50}m^{0.18737}$ steps.
- **Main claims:**
  1. Separation (1): $|kp-a|>\tfrac12N^{-4.13}$ for $1\le k\le N$, $p=\log_32$, in three ranges of $k$ (lines 20–26). [proved in note, given Period-thinning §5 for $k\ge2^{10^6}$ and the Entropy-bridge certificate below that]
  2. Four pools of starting heights each of size $\ge N/2^{45}$, pairwise separated (lines 35–43). [sketch; uses the rational grid of Block-dilations]
  3. Equal four-term sums force equal index tuples (lines 45–52). [sketch; "apply the four-term argument of Dilated-sums §§3–5"]
  4. Entropy count: $4(\log_2N-45)\le2.03064(0.36908(L+10)+1)$ would follow, which fails for $L\ge16384$; hence the deadline (lines 54–69). [proved in note, given 1–3, Renyi-bound and Ordered-sums §5]
  5. Asymptotic exponent $H(\mathrm{Bin}(4,1/2))\log_3(R/3)/4+o(1)$ for fixed $3<R<4.5$ (line 71). [sketch]
- **External inputs:** none published is named; the proof depends on unaudited notes: Period-thinning §5 and Signed-pade §5 (an in-house Padé proof of $|n\ln2-s\ln3|>n^{-4.13}$ for $n\ge2^{10^6}$, using an lcm bound $\ln L_d<1.00135d$), Entropy-bridge (computation), Dilated-sums §§1–5, Block-dilations, Renyi-bound, Ordered-sums §5, Open-stretches §1.
- **Lean:** none found (Grep for the note name, `escape`, `deadline`).
- **Manuscript:** not in the manuscript (Grep for `4.13`, `5.13`, `.18737`: no hit).
- **Red flags:** (a) Unconfirmed concern, dependency: claim 1 for large $k$ rests on an effective irrationality-measure bound for $\log_32$ with exponent $5.13$, proved only in the notes Signed-pade / Period-thinning; that exponent is close to the best values in the published literature, and Period-thinning §5 itself ends with "the common kernel and lcm estimates should be checked there as well". I did not audit those notes. (b) The statement is unconditional and about all trajectories ("assumes neither eventual closure nor the verification of small Collatz inputs", line 9) while steps 2–3 are given only by reference; on this reading the proof is not self-contained. Arithmetic checked: $H(\mathrm{Bin}(4,1/2))=2.03064$; $1-\log_32=0.36907$; at $L=16384$ the two sides are $12295.48$ and $12288.82$ (margin $6.66$ bits, as the stored output says) and the slopes are $0.74948>0.749469$ (very thin); $5.13(50+0.18737L)-L=-379<-350$ at $L=16384$; the three ranges in claim 1 are consistent with the Entropy-bridge row bounds. The note is explicit that the upper exit remains possible and nothing about return follows (line 11).
- **Triage class:** Conditional (in-house effective bound $|n\ln2-s\ln3|>n^{-4.13}$ of Signed-pade/Period-thinning; the Entropy-bridge computation; Dilated-sums and Block-dilations).
- **Priority for a full audit:** high — a strong unconditional statement about every large trajectory whose proof is a chain of six unaudited notes, with a thin final margin.

### Exact-phase-transfer.md (149 lines)
- **Kind:** proof note with a rational-arithmetic transfer certificate.
- **Subject:** a necessary condition on a hypothetical primitive positive cycle with $n\ge2^{125}$ steps: weighted counting of parity windows in angular cells (phases of $\log_3(x_i/m)$) gives $m\lambda/n<7549/58125<0.130$ and more than $0.262n/3$ inputs $\ge3m$; first for one explicit count pair, then for all large periods.
- **Main claims:**
  1. For a coprime pair with $n\lambda<\ln3$: exact shell/phase identities $h_i=S_i-\lceil ip\rceil$, $h_{i+1}=h_i+a_i-1_{u_i<p}$ (lines 21–42). [proved in note]
  2. Transfer bound (1): $\sum_{i:h_i\le2}2^{-W_i}<2^{60}$ with $k=248$ (lines 44–72). [computational certificate plus the integer-separation argument]
  3. $E/n>65/248$ and hence more than $65n/744$ inputs $\ge3m$ at the explicit pair (lines 74–92). [proved in note, given 2]
  4. $m\lambda/n<(1.8206-65/248)/12=7549/58125$ at the explicit pair (lines 94–105). [proved in note]
  5. General periods $n\ge2^{125}$ with $m\le2\cdot10^{37}n$ or $\lambda\ge8\cdot10^{-39}$: same coefficient and $\#\{x_i\ge3m\}>0.262n/3$ (lines 107–146). [proved in note; uses discrepancy bound (2) of Phase-reciprocal-budget]
- **External inputs:** none published ("no coprimality or cycle verification cutoff is needed"); Phase-reciprocal-budget (a cited note, manuscript line 3706) for the discrepancy bound; Weighted-shell-excursions for the method.
- **Lean:** none found (Grep for the note name, `phase transfer`, `7549`); the note says it "has not been formalized in Lean" (line 148).
- **Manuscript:** not in the manuscript by name; the manuscript has only the weaker coefficient $0.15176$ (line 3652, from Phase-reciprocal-budget). Odd-density (which feeds the cited note Shared-lifts, manuscript 467–492) reuses this note's "common right-edge routine" and its cut-ordering argument (Odd-density line 114).
- **Red flags:** none seen on a triage reading; several margins are thin. Checked: for the explicit pair, $\gcd(n,s)=1$, $\lambda=8.65352\cdot10^{-39}$ (inside the stated bracket), $n\lambda=0.508<\ln3$, $0<\log_32-s/n<10^{-75}$; $27m(g\ln3+3\lambda)<2^{248}$ with $m<s/(3\lambda)$ (ratio about 0.8); $8/27>67/248$; the chain $kW>65n-67J\Rightarrow E/n>65/248$; the reciprocal-sum identities of §4 ($O<3R/4$, $3mR=\sum c_i-E$); $(1.8206-65/248)/12=7549/58125$ exactly; in §5, $0.256m/2^{248}<y/2$ needs $0.256\cdot2\cdot10^{37}/2^{248}<2^{-126}$, which holds with 4% to spare. Re-ran `experiments/exact_phase_transfer.py` (2 s, passes, prints "Upper coefficient 7549/58125 strictly below 13/100"). The script itself prints "General bound verified conditional on the transfer below" — the transfer over 249 cells is the computational core and was not independently re-implemented. Line 148: "This is a necessary condition. A cycle obeying it could still exist."
- **Triage class:** Paper proof, not audited (with a script certificate; no external theorem).
- **Priority for a full audit:** high — an unconditional quantitative restriction on all cycles with $n\ge2^{125}$, with thin margins, whose routine is reused upstream of a manuscript paragraph (via Odd-density and Shared-lifts).

### Exceptional-power-descent.md (261 lines)
- **Kind:** mixture: short proofs, a computer-assisted theorem (Python), and an exhaustive range computation (C++/GMP/OpenMP).
- **Subject:** first-drop times $\tau(p^m)$ of prime powers under the shortened map: which exponents $m$ drop later than $\lfloor\log_2m\rfloor$ ("late"), and for which families of exponents a first drop is proved.
- **Main claims:**
  1. For odd $m$ and $p\equiv3\pmod4$, $d=v_2(p+1)$: the parity word of $p^m$ starts $1^d0$, and in each dyadic block the odd exponents realize every word of length $K+d$ with that prefix exactly once (lines 44–65). [proved in note]
  2. Every large dyadic block contains an exponent not dropped by $\lfloor(\log_23)\log_2m\rfloor$, and at least $\binom ns/n$ proved late drops (lines 79–109). [proved in note]
  3. Computer-assisted theorem: for bases 3, 7, 11, 19 every positive exponent of signed weight $\le6$ (sum of at most six $\pm2^b$) has a first drop, with sharp maxima 528, 356, 460, 528 (lines 111–166). [computational, with a finiteness reduction proved in the note]
  4. Exhaustive ranges: base 3 for all $m\le2^{40}$ (largest first drop 673 at $m=363213955315$), bases 7, 11, 19, 23 for $m\le2^{35}$ (lines 188–252). [computational, C++ not re-run]
  5. Asymptotic counts of late and never-dropping exponents (exponents $0.949955\ldots$, $0.935428\ldots$) (lines 14–24). [quoted from Power-descent-fourier, not proved here]
- **External inputs:** none published; Power-descent-fourier (another note) for claim 5; correctness of the C++ tree computation for claim 4.
- **Lean:** none found (Grep for the note name, `power descent`, `signed weight`).
- **Manuscript:** not in the manuscript. Cited by seven other uncited notes (Power-descent-fourier, Prime-power-bits, Sparse-products, Paired-powers, Base-interval-bound, Cycle-single-residue, Prime-classes).
- **Red flags:** none seen on a triage reading. Checked with my own script (`t_power.py`, parity word of $p^m$ computed modulo $2^{1400}$, first crossing $3^{S_j}<2^j$): $\tau(3^{363213955315})=673$ with 424 odd inputs; the four sparse record exponents give 528, 356, 460, 528; the four other range records give 555, 501, 466, 479 — all as tabulated. I re-read the finiteness reduction (lines 130–156) and the step "completions share $d+b$ decisions and $m\ge2^{b-1}$" is justified by $v_2(p^u-1)=d+v_2(u)$ and nonadjacency. The exhaustiveness of claims 3–4 (no unresolved prefix, full tree) rests on the programs. The note is clear that these are first drops below the start, not convergence, and that no single never-dropping exponent is excluded outside the families (lines 33–36, 254–260).
- **Triage class:** Computation log (computer-assisted theorem with a paper reduction; C++ range search not replicated).
- **Priority for a full audit:** medium — hub of the "power descent" group of notes; an infinite-family statement (claim 3) that depends on a program's exhaustiveness.


### Finite-band.md (76 lines)
- **Kind:** proof note with a script certificate (conditional).
- **Subject:** for a hypothetical nontrivial integer cycle of period $n\le2^{4096}$, more than $1/10000$ of the states exceed $5.251$ times the minimum; consequence: no parity word whose prefix multipliers all stay in $(1,5.25]$ can close integrally in that period range (except `10`).
- **Main claims:** (1) inequality (1): $n\le2^{4096}\Rightarrow\#\{x_i>5.251m\}/n>10^{-4}$, assuming verification below $2^{71}$ [proved in note, conditional, by reference for $n\ge2^{125}$]; (2) the window-count inequality (2) of §1 [proved in note; lines 25, 35 state the discrepancy and lag-count steps tersely]; (3) 157 continued-fraction records in 20 groups certify $n<2^{125}$ with margin $>0.000127$ [computational]; (4) $2^{125}\le n\le2^{4096}$ by Cycle-spread §§1–5 with other parameters [by reference + computational]; (5) §3: prefix band $1<Q_j\le5.25$ and $D\mid B$ are incompatible for $n\le 2^{4096}$ [proved in note from (1) plus a 51-bit factor count].
- **External inputs:** Bařina's verification of all starts below $2^{71}$ (web page link, line 3); Cycle-spread.md §§1–5 (uncited note outside this batch) for the long range; `experiments/finite_band.py` with `cycle_spread.py`.
- **Lean:** none found (Grep for `Finite-band`, `5.251`, "band" in `lean/ColoredCarry/*.lean`: no hit naming this note or its statement).
- **Manuscript:** not in the manuscript (no `5.251`, no reference to the note). But the manuscript-cited note Endpoint-defect cites it, as do the uncited notes Ordered-sums, Nine-signs, Dilated-sums, Dilated-triples, Pade-height-cap.
- **Red flags:** none confirmed. Checked: `finite_band.py` re-run (1 s) gives output identical to `finite_band_results.txt`; $bc-ad=1$, $a/b<\log_32<c/d$, $b+d=114208327604>2^{36}$; $0.152/(\ln2-(a/b)\ln3)\approx1.57\cdot10^{20}<2^{71}$; $|p-a/q|q^2=0.80<1$; $(2/\ln3+2\Delta)/12=0.15171<0.152$; record-1 bound $0.0001316>0.000127$; §3 final inequality: ratio $0.3333<1/2$ at $n=2^{36}$ with slope $0.130$. Two things not spelled out and not checked in detail: (a) the averaging step that turns the block-of-$q$ grid comparison into the uniform arc discrepancy $\Delta=10^{-6}$ (line 25, one sentence); (b) line 65 "every state is below $21000n$" needs $\lambda<\ln2$ (true because $Q_{n-1}>1$ forces the last bit 0 and $Q_n>1/2$, but the note does not say it). **Unconfirmed concern:** the half of the range $2^{125}\le n\le2^{4096}$ rests entirely on Cycle-spread, which this triage did not read.
- **Triage class:** Conditional (external $2^{71}$ verification; Cycle-spread §§1–5; script certificate).
- **Priority for a full audit:** high — a manuscript-cited note (Endpoint-defect) and five other notes rely on it; strong statement over a huge period range; half of it is by reference.

### Finite-prime-avoidance.md (85 lines)
- **Kind:** proof note (a barrier/limitation note) with exact examples; dated 15 December 2026.
- **Subject:** shows that an average division rate near the critical one does not force visits to any fixed finite set of primes: open integer paths and exact *rational* cycles whose odd states are all $\equiv-1$ modulo a chosen $M$.
- **Main claims:** (1) exponents $\equiv1\pmod{\mathrm{ord}_M 2}$ preserve the residue $-1$ mod $M$ under the accelerated odd map [proved in note, one line]; (2) §1: for every $s$ there are integer paths of $s$ odd steps staying in $(x_0,(1+\eta)2^hx_0)$ with all states $\equiv-1$ mod $M$ [proved in note]; (3) §2: exact rational closed orbits with the same property, all states $>s/(3\cdot2^{3h})$ [proved in note]; (4) the examples for $M=1705$ [computational]. The note states explicitly that this is "not a construction of a divergent integer orbit" (line 6) and "rational closure, not integer closure" (lines 64–65).
- **External inputs:** none.
- **Lean:** none found (the note itself says "No formal verification … is claimed", line 80; Grep confirms no module names it).
- **Manuscript:** not in the manuscript. Cited by the uncited notes Common-residue-cost and Saturated-prime-escape.
- **Red flags:** none seen on a triage reading. Checked by hand: residue preservation; $1<R_i<2^h$; the identity $x_i=R_i(x_0+\sum_{j<i}1/(3R_j))$; $D\equiv-2^{s-1}$ mod $M$ when $s\equiv1$ mod $H$; $0<\Delta<h$; the two lower bounds of §2; $\mathrm{ord}_{1705}(2)=\mathrm{lcm}(4,10,5)=20$. `finite_prime_avoidance.py` re-run (<1 s) reproduces the four output lines verbatim. The integrality step of §1 (lines 24–27, "backwards substitution") was read but not checked in detail.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — a negative/limitation result with short elementary proofs; nothing in the manuscript or Lean depends on it.

### First-drop-counts.md (73 lines)
- **Kind:** proof note with a finite computational certificate.
- **Subject:** the number $s$ of odd inputs before the first drop of a Collatz orbit is determined by the ordinary first-drop time $h$: $6^s<2^h<6^{s+1}$.
- **Main claims:** (1) for every integer $x>1$ that has a first drop, $6^s<2^h<6^{s+1}$, i.e. $s=\lfloor h\log_62\rfloor$ [proved in note for $x>3\cdot2^{22}$ + computational for $2\le x\le3\cdot2^{22}$]; (2) shell-counting inequality $A_r-A_{r-1}\le2B_r+r+1$ [proved in note]; (3) $C=\ln\rho<1.096843214<\ln3$ [proved in note with exact rational arithmetic]; (4) §5: the stronger shortened-length count $s=\lfloor k\log_32\rfloor$ [conditional on an external verification through $2.8\cdot10^{19}$; line 70 is truncated in my reading, so the exact final wording was read but not analysed]; (5) the note says the claim "proves the common odd count asserted by Conjecture 1, p. 5 of the 2024 Dropping Sets paper" (line 7).
- **External inputs:** for the main claim none beyond the script `first_drop_counts.py`. For §5: Rozier–Terracol, arXiv 2502.00948, Cor. 5.4 (not checked). Context only: a Nikzad–Frinkle–Bagherzadeh preprint (link to hexagonmath.org; not checked, the note says its proof is independent of it) and the rxiv.org "Dropping Sets" paper (not checked: I did not verify that the external Conjecture 1 says what the note says it says).
- **Lean:** none found. The note itself says "The separate Lean results cover orbit sums" (line 9), i.e. `DropSum.lean` formalizes Drop-sum-decoder, not this count. Grep for `First-drop-counts`, `log_6` in Lean: no hit.
- **Manuscript:** not in the manuscript. Used by Drop-sum-decoder §3 (whose other sections are Lean-backed) and by Drop-factor-counts.
- **Red flags:** none found. This is one of the few notes whose main proof I followed step by step: the reduction to $\rho<3$; $c^j<2^r$; the two cases $E\ge r+1$ / $E\le r$ (injectivity of the shift by $j$; one residue mod $2^{r+1}$ per parity word; two of three representatives coprime to 3); the boundary sum $(K+2)/(9\cdot2^{K-1})$; the weighted binomial tail. Recomputed with exact fractions (`t_fdc.py`): $(3L+1)^{63}<2^{100}L^{63}$ true; $(4/3)^{100}<(5/3)^{63}(29/30)^{100}$ true; total $=1.0968432131<\ln3=1.0986123$ (margin $0.0018$, thin but exact); $K=60$ total $0.22912<0.23$. `first_drop_counts.py` re-run (about 2 minutes) reproduces "12582911 starts, 141 pairs, maximum 246 first at 8088063" and the two bounds in billionths. Still "not audited" in the sense of the brief: no second reader, and claim (5) about the external conjecture is unverified.
- **Triage class:** Paper proof, not audited (with a finite computation; unconditional).
- **Priority for a full audit:** high — an unconditional theorem that the note presents as settling a conjecture from the literature; it should get a line-by-line audit and a check of the external statement before any such claim is repeated.

### Floor-conditioned-budget.md (65 lines)
- **Kind:** proof note with an exact-arithmetic script; dated 15 December 2026.
- **Subject:** an explicit upper bound for the total logarithmic correction $\sum\log(1+1/(3x))$ over a forward-injective set of odd states (or a finite distinct odd-return segment) lying above a floor $L=3\cdot2^{K}$.
- **Main claims:** (1) shell inequality $A_k-A_{k-1}\le2B_k+\eta_k$, where $B_k$ counts parity words obeying *all* prefix height inequalities [proved in note]; (2) for $K=123$: $\sum_{x\in S}\log(1+1/(3x))<0.016392$ [proved in note + computational: exact DP through $k=512$, binomial tail beyond]; (3) hence the number of distinct cycles at the "Reverse-anchor example clock" is $<1.90\cdot10^{36}$ (was $2.17\cdot10^{36}$) — "This still permits one" (line 40) [conditional on the Reverse-anchor enclosure of the gap]; (4) single distortion factor $<1.017$ for any finite distinct segment with all inputs $>L$ [proved in note]; (5) general explicit bound $(10/27)(0.967)^K/(1-0.967)+(K+2)/(9\cdot2^{K-1})$ for $K\ge123$ [proved in note; note that this generic formula gives about $0.181$ at $K=123$, far weaker than the DP value — consistent, not an error].
- **External inputs:** Shared-targets.md (definitions of $T$, $F$, the earlier bound $0.018747$); Reverse-anchor.md (gap $>8653\cdot10^{-42}$) for claim 3 only. Literature (Applegate–Lagarias, Krasikov–Lagarias) cited as context only, "No external density theorem used".
- **Lean:** none found. The note says "All new arguments are paper proofs, not Lean theorems" (line 3) and "No new kernel claim" (line 62); Grep for the note name in Lean: no hit.
- **Manuscript:** not in the manuscript as stated. The note says the qualitative uniform distortion theorem "already occur[s] in the manuscript" (line 54): that is `cor:uniform` ("Uniform scalar distortion", tex line 386); the explicit constant here is not there. Cited by First-drop-counts (which reuses the method), Merged-endpoint-budget, Period-thinning, Cycle-odd-range.
- **Red flags:** none seen on a triage reading. Checked: the prefix inequality $c^{a_t}>2^{t-k+K-1}$ from $L<T^t(x)\le X_kc^{a_t}/2^t$; the DP indexing; `floor_conditioned_budget.py` re-run (2 s) gives output identical to the stored results (total $0.016391106685$, conditioned part $0.016390731796$, tail $3.7489\cdot10^{-7}$); $30001^{6309}<2^{10000}10000^{6309}$ and $(4/3)^{100}<(5/3)^{63}(0.967)^{100}$ both true in exact arithmetic; $0.016392/8.653\cdot10^{-39}=1.894\cdot10^{36}$; $e^{0.016392}=1.01653$. Not checked in detail: that in case (ii) every state $T^t(x)$, $t\le k+1$, of a retained label is above $L$ (it seems to follow from the $k+1$ discarded odd states, as the note says at line 9).
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — its counting method is the base of First-drop-counts and is used by Period-thinning; the numerical constant depends on a DP that only the script certifies.

### Forced-prime-visits.md (427 lines)
- **Kind:** mixture: computer-assisted statements with paper reductions, plus a motivation section and a limitation section.
- **Subject:** when an odd-Collatz path confined to a band above its start must meet a multiple of 341 (or of 11 or 31), and an unconditional recurrence statement for a set of eight small primes.
- **Main claims:** (1) a path with $X\le x_j\le2.003X$ meets a multiple of 341 by step 11,125, and 11,124 steps are possible [computational with a paper reduction; small starts $<10^{11}$ by the argument of Avoiding-341]; (2) $2.003910\le R_{341}\le2.003919$ [computational: residue-layer extinction at step 82,346; two explicit words $A$, $B$ for the upper bound]; (3) statement (1) of the note: every nontrivial positive cycle or infinite nonrepeating path has infinitely many positions with $x_i\equiv5\pmod8$ or $\gcd(x_i,5\cdot7\cdot11\cdot13\cdot17\cdot19\cdot23\cdot31)>1$ [computer-assisted: strongly-connected-component decomposition of residue graphs; then a short paper argument on constant runs]; (4) quantitative form $h\ge\lceil s/(1351+9B)\rceil$ and $h(n)=\Omega(\log n)$ [proved in note from (3)]; (5) §4: no fixed finite set of primes can force a contradiction (integer paths and rational cycles all $\equiv-1$) [proved in note; same construction as Finite-prime-avoidance]. Third table row ($R=2.453355$) is proved in Avoiding-341, not here.
- **External inputs:** Avoiding-341.md (small-start check below $10^{11}$ and the third row); Mixed-341.md, Small-prime-dichotomy.md, Prime-chain-transfers.md as context; scripts `forced_341.py`, `forced_small_primes.py`.
- **Lean:** none found ("No claim of novelty or formal verification is made", line 41; Grep: no hit).
- **Manuscript:** not in the manuscript. Cited by Cycle-odd-range (uncited note).
- **Red flags:** none seen on a triage reading. Checked: both scripts re-run (2 s each) and their JSON equals the stored results (first empty layer 11,125; witness 11,124 steps, 17,631 halvings, residues 154→227; extinction 82,346; graph table; totals); product of the eight primes $=1{,}152{,}646{,}495$; $x\equiv5\pmod 8\iff e\ge3$; $d=31867\alpha-50508=1.05\cdot10^{-5}>0$, $c=24727-15601\alpha=2.62\cdot10^{-5}>0$; the two run identities and the bound $B$; the count $1351+9B$; my own check that the words `111122112222` (mod 31) and `11112222222222` (mod 19) reach residue 0 after at most 64 and 49 digits, i.e. 63 and 48 clean digits as in the note; the mod-5 stage of the graph table by hand. Not checked in detail: the weights bookkeeping giving $(1255,9,1349,1353)$ (only the script certifies it), the $\Omega(\log n)$ paragraph, the reduced-denominator argument at the end of §4, and the small-start reduction (depth-24 words) that replaces an enumeration below $10^{11}$.
- **Triage class:** Computation log (computer-assisted necessary conditions with paper reductions).
- **Priority for a full audit:** medium — claim (3) is unconditional and rests on one script's graph bookkeeping; nothing in the manuscript or Lean depends on it. The note ends by saying none of the constructions gives a nontrivial cycle or a divergent orbit.

### Gap-decoder.md (126 lines)
- **Kind:** proof note with exact tests and a decoder.
- **Subject:** how far the low $k$ bits of the unsigned changes $|x_{i+1}-x_i|$ along $L$ shortened steps determine the start modulo $2^{k+L}$.
- **Main claims:** (1) for $k\ge3$, $L\ge2$ exactly $N-16$ classes mod $N=2^{k+L}$ are identified uniquely; the 16 exceptions are $x_0\equiv-q,0,q,2q\pmod{N/4}$ and pair up by the boxed formula [proved in note]; (2) for $k\le2$ or $L=1$ every realizable record has exactly two starting classes [proved in note]; (3) for integer starts the first collision other than $(1,2)$ is at $(B-1,B)$, $B=2^{k+2\lfloor L/2\rfloor-1}$ [proved in note, tersely, line 24]; (4) first-difference formula for two given starts [proved in note]; (5) on a primitive nontrivial integer cycle the mod-8 gap sequence has the full period [proved in note from (1)].
- **External inputs:** none (Orbit-fingerprint.md for the untruncated version).
- **Lean:** `ColoredCarry/OrbitFingerprint.lean` (`gap_abs`, `two_gaps`, `least_gap`) formalizes the *untruncated* statements of Orbit-fingerprint. The note itself says the Lean file "does not certify the modular count or its decoder" (line 123). So: ingredient only; no Lean statement of this note's claims.
- **Manuscript:** not in the manuscript. Cited by Orbit-fingerprint, Sparse-gap-CRT, Rotation-gap.
- **Red flags:** none found. Checked by an independent brute force (`t_gapdec.py`, not using the repository code): for $q\in\{1,3,5\}$ and all $k,L\in\{1,\dots,5\}$ the number of uniquely identified classes, the exception set and the eight pairs agree with claims (1)–(2); for $q=1$, $k\in\{3,4\}$, $L\in\{2,\dots,6\}$ the first collision is at $(B-1,B)$. Identity (1) of the note verified by hand in all four parity cases. `gap_decoder.py` commands reproduce the twenty-step example, the pair table and "first distinguishing step 22"; `selftest` prints the stated counts. `dyadic_audit.py` and `record_check.cpp` not run.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — elementary, self-contained, and the stated classification passes an independent brute force on small parameters.

### Gap-lattice.md (64 lines)
- **Kind:** proof note with finite certificates.
- **Subject:** a polynomial-time test: with two prescribed factors at fixed positions of a parity word and two free gaps, integral closure forces a lattice point $(x,y)$ (the two gap carries) in a rectangle on a line modulo $D$; an empty rectangle excludes all completions.
- **Main claims:** (1) the carry decomposition of $w=RGSJ$ and the inclusive bounds $3^u-2^u\le C(G)\le2^{g-u}(3^u-2^u)$ [proved in note]; (2) the lattice-point count by a Euclidean floor-sum recursion [proved in note]; (3) four exclusions at $(n,s)=(46,29),(485,306),(1539,971),(2593,1636)$ for the stated family [computational]; (4) at $(1539,971)$ the two points surviving modulo $D/167$ do not decode to gap words [computational]. The note states the limits: "This conclusion only concerns words with the indicated fixed positions, lengths and counts" (line 57).
- **External inputs:** Valley-price.md (context), Rotation-gap.md (inverse carry recursion used by `gap_decode.py`).
- **Lean:** `ColoredCarry/ResonantClosure.lean` (`closed_iff_dvd`, `closed_dvd`) is cited for the fact that a positive integer return needs $D\mid C(w)$ — an ingredient. The lattice test itself is not formalized ("separate from the Lean verification", line 61).
- **Manuscript:** not in the manuscript. Cited by Rotation-gap and Minimum-anchored-inverse-compatibility.
- **Red flags:** none seen on a triage reading. Checked: the four-term carry formula by hand from $C(AB)=3^{|B|_1}C(A)+2^{|A|}C(B)$; the extreme carries; the lengths of all four rows add up; $\binom{26}{17}$ has 7 digits; `gap_lattice.py` (9 s) prints "full lattice empty" for all four clocks, the two hits modulo $D/167$, 24,906 rectangles and 27,057 completion tests; `gap_decode.py` (3 s) reproduces the second table (bit lengths 748/766, 765/751, residues 73 and 51). Floor-sum reciprocity read, not checked in detail.
- **Triage class:** Paper proof, not audited (finite certificates for a specified family).
- **Priority for a full audit:** low — an explicit finite test with honest scope; nothing depends on it in the manuscript.

### Gaps-combinatorial.md (322 lines)
- **Kind:** proof note (asymptotic existence by a randomized construction) with a small finite illustration; dated 16 December 2026.
- **Subject:** a limitation result: *rational* cycles showing that the $\sqrt s$ lower bound for the number of phase mismatches cannot be improved in order by the pairwise spacing tests alone.
- **Main claims:** (1) Theorem: for large upper convergents $N/s$ of $\log_23$ there are positive rational cycles with $|k_t-t|=O(\sqrt s)$ uniformly, in particular $k_1=\Theta(\sqrt s)$ [sketch: §1, many $O(\cdot)$ steps]; (2) all pairs of states satisfy $|x-y|\ge\sqrt s\,2^{v_2}3^{v_3}$ [sketch: §§3–4, probabilistic choice of blocks, union bounds]; (3) minimum within $2^{-\Omega(\sqrt s)}$ of an odd integer with integer exterior of $\gg\log s$ steps [sketch: §2, greedy tuning]; (4) reduced denominator exactly $D$ for a fraction $\gg1/s$ of the choices [sketch: §5, Fourier and inclusion–exclusion]; (5) finite example $s=79335$, $N=125743$ [computational; with *smaller constants*, and it "fails even binary separation at positions 0 and 21" (line 321), so it does not illustrate claim (2)]. The note says: "No statement is made about … integer closure".
- **External inputs:** Drop-reset-height.md §1 (elementary bound $1/\delta=s^{O(1)}$), Successor-balanced.md §1 (exterior construction), Denominator-phase.md (the bound being tested). All uncited notes outside this batch.
- **Lean:** none found (Grep for the note name: no hit).
- **Manuscript:** not in the manuscript. Cited by Gaps-many and the Decode-* / 2026-12-16 inventory notes.
- **Red flags:** none seen on a triage reading, but the proof is asymptotic with no explicit threshold and I did not follow §§3–5 step by step. Checked: $(7\alpha-11)\cdot4000=378.9>370$; $0<5-3\alpha<1$; the weight change $c\rho^j$ with $c=2^5/3^4$, $\rho=2^{11}/3^7$; the greedy invariance of $[0.46,0.54]$ and "three greedy updates suffice" ($0.42/\rho^3=0.5115$); $1/4235=1/(2187+2048)$; $2-100/28<-1$; `gaps_combinatorial.py` re-run (1 s) reproduces $m=7869511$, error below $2^{-63}$, 125725 bits, shift 31867 with 29730 mismatches, longest repeat 782, and the failure at positions 0 and 21.
- **Triage class:** Paper proof, not audited (asymptotic, sketch-level in places).
- **Priority for a full audit:** low — a negative result about a proof strategy; nothing in the manuscript or Lean depends on it.

### Gaps-dense.md (277 lines)
- **Kind:** proof note with exact finite tests; dated 16 December 2026.
- **Subject:** primitive rational cycles whose first phase comparison fails by exactly one at (almost) every position: either a positive proportion of "exceptional" positions, or a growing denominator/peak ratio.
- **Main claims:** (1) alternative (1): for all sufficiently large $s$ with $0<\delta\le1$, $\#\{\text{exceptional}\}>10^{-6}s$ or $h(M/m)(1+1/(s\delta))>s^{1/50}$ [proved in note by an encoding/counting argument; no explicit threshold]; (2) the signed difference keeps the full reduced denominator (§1) [proved in note]; (3) in the exception-free case the signed numerators follow the deterministic map $F(v)=(-1)^{t+1}(3v+1)/2^t$, and an equivalence with integer cycles when $3^\ell>2^P$ [proved in note]; (4) sharper exponents $0.05268$ and $0.13747$ in the exception-free cases [proved in note, briefly]; (5) at $(s,N)=(15601,24727)$ the exact class is excluded by following 11,785 signed starts to $-1$; joint residue table at radii 1–6 [computational].
- **External inputs:** Gaps-signed.md (identity (2), bound (3)); Gaps-obstruction.md (the examples). No external theorem.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Cited by Gaps-many, Gaps-obstruction and inventory notes of 2026-12-16.
- **Red flags:** none confirmed; margins are thin and the theorem has no stated onset. Checked: $H_2(5/8)=0.95443<0.955$; failure fractions $5\alpha/8+0.00505=0.99565<1$; total exponent $0.021+1.02\cdot0.955=0.9951<1$; $25000e<2^{17}$; derivation of $hM\le s^{2.02}$ and $|z_i|<2^B$ from the failure of both alternatives; $1/H_2(1/\alpha)-1=0.05268$; tribonacci exponent $0.1375$; $665\cdot24727=1054\cdot15601+1$. `gaps_dense.py` re-run (1 s): "all signed starts reach -1 11785", radius table 0,0,0,0,975,14951, and "143 203 joint 113867 upper 106068" as in the note. Not checked in detail: the decoding paragraph (lines 166–193), in particular that the recorded data determine all $d$ and $a_j$; the $O(n)$ bound on the starting discrepancy.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** medium — an unconditional (asymptotic, non-effective in onset) restriction that also covers hypothetical integer cycles; counting margins below 0.5%.

### Gaps-many.md (283 lines)
- **Kind:** proof note using an external Diophantine theorem; dated 16 December 2026.
- **Subject:** for primitive rational returns, the average number $\bar k$ of phase mismatches times $\log_2h$ is at least about $N/2$ when $\bar k=O(\sqrt s)$; hence for integer cycles $\bar k/\sqrt s\to\infty$.
- **Main claims:** (1) Theorem (1): $\liminf\bar k\log_2h/N\ge1/2$ along sequences with $\bar k=O(\sqrt s)$ [proved in note, conditional on the external theorem, ineffective]; (2) "in any sequence of nontrivial positive integer cycles with least odd periods tending to infinity, $\bar k/\sqrt s\to\infty$" [follows from (1) at $h=1$]; (3) §1 sparse-sum lemma (2) [proved in note from the $p$-adic Subspace Theorem by a minimal-subspace argument]; (4) §2: no binary cut vanishes in a primitive return [proved in note]; (5) §4: individual-shift version (8) and the mechanical example with $\gcd(C,D)=1$ [proved in note / computational]. The note says "The proof is ineffective. It gives neither a rate of divergence nor a finite period from which a given improvement holds."
- **External inputs:** the $p$-adic Subspace Theorem (Evertse's lecture notes, Theorem 1.1; used "in the rational coordinate form recalled" in Successor-width.md §1); Denominator-phase.md §§1–2 (return sum bound, level count $R\le\bar k$); Drop-reset-height.md §1 ($\Delta=O(\log s)$); Denominator-83.md (rotated return formula); Successor-cancellation.md.
- **Lean:** none found. (`AgreementBudget.lean` and `ThreeWindows.lean` mention the Subspace Theorem but belong to other, manuscript results and state that the Subspace step is a paper argument.)
- **Manuscript:** not in the manuscript. The manuscript uses the Subspace Theorem for different statements (tex lines 1282, 1663, `thm:mismatch` at 1812 on parity mismatches between two orbits); this theorem on phase mismatches of one cycle is not there.
- **Red flags:** **unconfirmed concern** — the result is a strong qualitative statement about all hypothetical integer cycles and rests on (a) a delicate application of the Subspace Theorem with a varying integer $h$ and a minimal-subspace/limit argument (lines 55–115) and (b) three unaudited notes. I did not follow (a) step by step and cannot confirm or refute it at triage depth. Consistency checks that pass: the first-case product $|U|h^m2^{-B}\le2^{-\eta B}$; the logic "(1) at $h=1$ forces $\bar k\ne O(\sqrt s)$"; `gaps_many.py` (1 s) reproduces 599 words, 54,352 arcs, 805,072 cuts and the two mechanical examples (mismatch counts 41/1 and 15601/1).
- **Triage class:** Conditional ($p$-adic Subspace Theorem; Denominator-phase, Drop-reset-height, Successor-width).
- **Priority for a full audit:** high — strongest statement of the Gaps group, unconditional in form, ineffective, and dependent on a subtle Subspace Theorem argument.

### Gaps-obstruction.md (476 lines)
- **Kind:** proof note (asymptotic existence, partly probabilistic) with a finite witness; dated 16 December 2026.
- **Subject:** a limitation result: rational cycles with dense phase mismatches at any fixed list (or a slowly growing list) of nearby shifts that nevertheless pass the ordinary and signed spacing tests and admit local integer realizations.
- **Main claims:** (1) recurrence (1) for the signed rescaled difference $Z_j$ [proved in note]; (2) Theorem: for each fixed $R$ infinitely many primitive rational cycles with exponents 1 and 3, $x_j\asymp s^2$, minimum within $\exp(-c(\log s)^2)$ of an integer, mismatches at every position for odd $r\le R$, $Q(B_j),Q(Z_j)\gg s$ [sketch: §§1–4]; (3) joint local integer realizability on windows of $\gg\log s$ steps [sketch: §5]; (4) §7 strengthening to $R=\lfloor s^a\rfloor$, $a<\gamma\approx0.1845$, via the local lemma [sketch]; (5) finite witness at $(s,N)=(15601,24727)$ [computational]. The note says it "provides neither globally consistent integer states nor a counterexample to cycle exclusion" (lines 63–64).
- **External inputs:** Drop-reset-height.md §1 (logarithmic estimate, used several times), Successor-balanced.md §1 (exterior), Denominator-phase.md, Drop-spine-spacing.md.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. Cited by Gaps-dense and the 2026-12-16 inventory notes.
- **Red flags:** none seen on a triage reading; §§2–5 and §7 are asymptotic arguments that I read but did not verify line by line (equidistribution by trigonometric approximation, greedy tuning across orders, local lemma). Checked: recurrence (1) by hand; $\gamma=(\alpha-1)/(2\alpha)=0.18454$; `gaps_obstruction.py` re-run (3 s) reproduces the §6 table (mismatches 15601 / 4523 / 15601; minima 199193/11470, 22/22, 199264/34409), minimum near 129088991, 24,712-bit denominator, "multiple 4 fails at 19 2679".
- **Triage class:** Paper proof, not audited (asymptotic, sketch-level in places).
- **Priority for a full audit:** low — a negative result about tests; nothing depends on it except as the example family discussed in Gaps-dense.

### Gaps-signed.md (221 lines)
- **Kind:** mixture: exact finite test plus an asymptotic bound via an external theorem; dated 16 December 2026.
- **Subject:** at a phase mismatch, a ternary condition on the incoming gap and a binary condition on the outgoing gap constrain one signed integer; finite certificates and an asymptotic lower bound on the number of mismatches.
- **Main claims:** (1) identities (1)–(2) and the real bounds (3)–(4) for $z_j$ [proved in note; (3) uses Denominator-phase §2]; (2) at $(N,s)=(65,41)$ a local pattern forces $z\equiv0\pmod{243}$, $z\equiv13\pmod{16}$, least positive value 3645, excluding integer completions "within five levels of the top" [proved in note + computational]; (3) local inequality (6) [proved in note from the $p$-adic Subspace Theorem; ineffective]; (4) for integer cycles $\bar k\ge(\sqrt{8\alpha/3}-o(1))\sqrt s$, and $(2\sqrt\alpha-o(1))\sqrt s$ for bounded exponents [proved in note, conditional on (3) and two other notes].
- **External inputs:** $p$-adic Subspace Theorem (via Successor-width.md §1); Denominator-phase.md §§1–2; Drop-reset-height.md §1; Successor-cancellation.md.
- **Lean:** none found.
- **Manuscript:** not in the manuscript. The note itself says its asymptotic conclusion is strengthened by Gaps-many (line 14): claim (4) is superseded by Gaps-many's $\bar k/\sqrt s\to\infty$; the identities and the finite residue test are still used (Gaps-dense §1 and §4 cite them).
- **Red flags:** none seen on a triage reading. Checked: $12\cdot65=19\cdot41+1$; $3^{-1}\cdot7\equiv13\pmod{16}$; least joint value $3645=15\cdot243$ and $-243\equiv13\pmod{16}$; $(KX/Y-1)sX/D=91.117\in(91,92)$; $92\cdot2^5<3645$; the displayed word has 41 letters and sum 65; `gaps_signed.py` re-run (1 s) prints "position 38 separate 243 13 joint 3645" and "9339 words, 95651 paired gaps". The Subspace argument of §3 and the averaging of §4 were read, not checked in detail.
- **Triage class:** Conditional ($p$-adic Subspace Theorem; Denominator-phase; Drop-reset-height) — with the asymptotic part superseded by Gaps-many.
- **Priority for a full audit:** medium — supplies the identities used by Gaps-dense and Gaps-many; its own asymptotic bound is superseded.

### Geometric-crossing-codes.md (88 lines)
- **Kind:** proof note (terse) with exact finite tests; dated 15 December 2026.
- **Subject:** the parity bit of a Collatz step is the "mechanical" reference bit except exactly when the state crosses a base-three shell; coding orbit words by a fixed-slope mechanical reference plus shell crossings.
- **Main claims:** (1) exact pointwise rule $1_{\ell_{i+1}\ne\ell_i}=|a_i-1_{x_i<2\cdot3^{\ell_i}}|$ and the terminal-phase formulas of §1 [proved in note]; (2) uniform coding with error $o(n)$, and with a power saving $O(n^{14.3/15.3}(\log n)^{1/15.3})$ using an external irrationality measure [proved in note, tersely; second part conditional on Lagarias]; (3) capacity bound $P_l(e)$ and $V/n\le(X/n)/r_0+o(1)$ for visits below $n^A$ [proved in note, tersely]; (4) for families of primitive integer cycles $\limsup L/(F/D)\le864\limsup X/n$ [conditional: uses an inequality from "the prior note" (Edit-factor-packing) and Lagarias]; (5) §4 canonical limiting phase on a nonrepeating orbit [conditional on the manuscript's visit bound $O(H^{\beta})$, which the note itself calls "a paper theorem requiring separate audit"]; §5 refractory time for near returns [conditional on Lagarias].
- **External inputs:** Lagarias, *Ternary expansions of powers of 2*, JLMS 79 (2009), Lemma 2.2 ($|p-a/q|\ge1/(1200q^{14.3})$; wording not compared with the source); the mixed-height visit theorem (manuscript; exponent $H_2(p)-0.000055$); Edit-factor-packing.md and Mixed-height-frequencies.md.
- **Lean:** none found ("Paper proofs, not new Lean theorems", line 3; line 87 calls the shell-bit identity a "good next Lean target", i.e. not done). Grep: no module names the note.
- **Manuscript:** the shell rule of §1 and the bound $\sum\epsilon_i\le(1+\ln n)/(3\ln3)$ are restated, with their two-line proofs, at the start of `sec:shellres` (tex lines 4329–4344); that section cites Shell-residue-law.md, which takes the rule from this note (Shell-residue-law line 22). The manuscript's analogous cycle corollary (tex lines 4318–4326, constant from $p=1/1024$) is the Edit-factor-packing version, not this note's 864 bound. §§4–5 are not in the manuscript. `research/INVENTORY.md` line 1808 lists this note as an unaudited dependency of the cited notes.
- **Red flags:** none seen on a triage reading. Checked by hand: the pointwise rule in both parity cases (including that the shell index moves by at most one); $C\le(1+\ln n)/(3\ln3)$; $g(1/288)<19/288$ from $\log_2576<9.25$, $\log_2290<8.25$, $1/\ln2<1.5$, and $15\cdot19/288<1$ (margin $3/288$); $864=3\cdot288$. `geometric_crossing_codes.py` re-run (1 s) prints the stated counts (103000 pointwise checks, …, 52800 phase-error positions). Not checked in detail: the block discrepancy count of §2, the capacity formula $P_l(e)$, the charging inequality $(e+1)(V-l+1-P_l(e))\le lE$.
- **Triage class:** Conditional (Lagarias 2009 Lemma 2.2; manuscript visit bound for §4; Edit-factor-packing for claim 4). §1 alone is an elementary paper proof.
- **Priority for a full audit:** high — its §1 rule is the starting identity of manuscript section `sec:shellres` through the cited note Shell-residue-law, and INVENTORY records it as an unaudited dependency.

### Global-peak-novelty.md (51 lines)
- **Kind:** proof note (terse) with exact finite tests; dated 16 December 2026.
- **Subject:** for successive even peaks of an orbit (shifted by one), height per elapsed step tends to infinity on a divergent orbit or on high cycles; a height-weighted bound for the part of the peaks supported on any small prime set; an exact "novelty" identity.
- **Main claims:** (1) $T=A/n\to\infty$ on a fixed hypothetical divergent orbit and uniformly on cycles with minimum $\to\infty$ [conditional on eq. (4) of Peak-rough-separation.md, i.e. Evertse 1984 Theorem 2; ineffective]; (2) for any prime $p$ and $0<\delta\le1$: consecutive $\delta$-marked peaks at distance $N$ have $H_{\rm later}<(\ell/\delta+\alpha)N$, hence inequality (G) [proved in note]; (3) $\gcd(q_i,q_{i+1})=R_S(\gcd(X_i,2^{h_i}-1))$ and the identity for $V$ [proved in note]; (4) $V/A\to2$, $V/n\to\infty$ in the two hypothetical settings [conditional on (1)]; (5) explicit expanding family $X_i=9^i8^{K-i}u-9$ showing no universal upper bound on renewal per step [proved in note]. The note says "Both scalar problems open" and "do not interpret V/n as a drift of the scalar orbit".
- **External inputs:** Peak-rough-separation.md eq. (4) (from Evertse 1984, Theorem 2, an $S$-unit estimate); Peak-clock-amortization.md, Reciprocal-prime-mass.md (context).
- **Lean:** no module names this note, and the note says "Paper proof, not Lean verified" (line 3). An ingredient does exist: `ColoredCarry/EvenCharge.lean` (written for Ordinary-time-prime-spacing and Growing-peak-overlap) proves `evenCharge_endpoint` ($2^n(x_n+1)=3^{s}(x+1)+\text{evenCharge}$), `evenCharge_pos`, `evenCharge_bound` (charge $\le3^n-2^n$) and `evenCharge_common_bound` (a common divisor of $x+1$ and $x_n+1$ across an arc with an even input is $\le3^n-2^n$). That is exactly the step "$2^NY-3^sX=C$, $0<C<3^N$, $\gcd(X,Y)\le C$" of §2 for one pair of states; the marking argument, inequality (G), the novelty identity and the asymptotic claims are not formalized.
- **Manuscript:** not in the manuscript. Cited by Growing-peak-overlap and Totient-order-budget (uncited notes).
- **Red flags:** none seen on a triage reading. Checked by hand: the peak-arc identity $2^{h+d}X_{i+1}=3^d(X_i+2^h-1)$; the marked-gap chain $3^N>C\ge\gcd(X,Y)\ge\min(X,Y)^\delta$; the layer-cake integration giving $b+\ell n(1+\ln T)$; the gcd identity (ultrametric step); the counterfamily ($X_{i+1}=9(X_i+1)/8$, $X_i\equiv7\pmod 8$, $v_2(X_i+1)=3$, $v_3(X_i)=2$). `global_peak_novelty.js` re-run under node prints exactly the stored JSON (1512 paths, 18758 arcs, …, 273 bits). Not checked: the imported inequality and the double limit ($K\to\infty$ then $R\to\infty$) of §1.
- **Triage class:** Conditional (Evertse 1984 Theorem 2 via Peak-rough-separation eq. (4)).
- **Priority for a full audit:** low — elementary identities plus one imported ineffective estimate; nothing in the manuscript or Lean depends on it.

### Global-return-cost.md (248 lines)
- **Kind:** proof note (combinatorial optimization) with worked examples and a checker.
- **Subject:** how many "extra" halvings an odd path of $ax+b$ must spend so that prescribed divisors recur at prescribed slots; exact prices by interval inequalities, by joint gcd tests, and by a potential certificate on residues.
- **Main claims:** (1) for a pair of marked slots, $\gcd(m_i,m_j)\mid C_{ij}$, giving interval inequality (1) [proved in note]; (2) Path theorem: $N-s\ge L$ (maximum weight of disjoint intervals), and $L$ is the exact minimum for the interval system [proved in note, longest-path duality]; (3) Cycle theorem (2): $N-s\ge\lceil\max_Wc(W)/w(W)\rceil$, exact for the periodic interval system [proved in note]; (4) §3: a positive odd trajectory with prescribed divisors and exponents exists iff all pairwise gcd tests hold; periodic version gives a closed *modular* walk only [proved in note]; (5) §5: $\sum\lambda_mh_m\le AN+Bs$ on every closed walk iff a potential exists; e.g. $3(h_5+h_{11})\le N+s$ [proved in note + computational certificate]. The note says: "A closed residue walk need not lift to an integer cycle" and that the certificates "give no proof that a hypothetical cycle must visit enough of the selected moduli".
- **External inputs:** Mixed-341.md for the quoted inequality $163(h_{341}+h_{341^2})\le11N+23s$; Return-lifting.md, Prime-index-carries.md (context).
- **Lean:** none found ("without a claim of … formal verification", line 247; Grep: no hit).
- **Manuscript:** not in the manuscript. Cited by Record-rank and Small-prime-dichotomy (uncited notes).
- **Red flags:** none seen on a triage reading. Checked with my own arithmetic: both example paths and their extras $(0,0,2,1,0,0)$ and $(0,1,0,3,0,1,0)$; all shared divisors in the two tables (5, 11, 31, 5, 7 and 7, 49, 29, 23, 7); $C=19,23,29,31$ for the $g=31$, $k=3$ example; $C_{03}=65$ for 45; $\binom{11}{6}=462$. `global_return_cost.py` re-run prints JSON equal to the stored results. The duality proofs of §2 were read and look standard; not checked in detail. The "138 of 462" and "(2,5,0) unique" statements rest on the script.
- **Triage class:** Paper proof, not audited.
- **Priority for a full audit:** low — bookkeeping results of a standard type; nothing in the manuscript or Lean depends on them.

### Grammar-height.md (68 lines)
- **Kind:** proof note with exact finite checks; dated 14 December 2026.
- **Subject:** a positive Collatz segment with distinct states whose parity word has a run-length straight-line grammar with $g$ rules has length $n\le(2^g-1)\log_2(x_0+1)$.
- **Main claims:** (1) repetition bound: if a positive integer trajectory legally follows $U^t$ and the base does not return to its start, $t\ell\le\log_2(x+1)+\ell\log_23$ [proved in note; the note says the lemma is classical]; (2) Theorem (grammar-height bound): $n\le(2^g-1)\log_2(x_0+1)$ for a segment with no repeated state, also for a primitive positive cycle [proved in note]; (3) factor-count bound: a grammar with $g$ rules has at most $g(m-1)$ distinct factors of length $m$ [proved in note, standard]; (4) family $W_k$ with $g(W_k)\ge2^k/(4k-1)$ realized on positive, distinct, above-start segments [proved in note]. The note says the result "is not an exclusion of all divergent trajectories or primitive positive cycles".
- **External inputs:** none for the proofs. References for context: Bernstein–Lagarias 1996; Navarro–Olivares–Urbina (arXiv 2404.07057); a web post "Lemma R" (rstation.ai). None checked.
- **Lean:** none found ("No new Lean source, no kernel verification for this theorem", line 65; Grep for "grammar" in `lean/ColoredCarry`: no hit).
- **Manuscript:** **yes, although the note is not cited by name.** The whole note is reproduced as the section "Arithmetic height and reusable parity grammars", tex lines 2657–2751: the repetition bound (2660–2674), the theorem "Arithmetic grammar-height bound" with the same statement and the same event-count proof (2686–2719), the $W_k$ family and the factor bound (2721–2747); the manuscript cites only the script `grammar_height.js` and says "The theorem is not kernel-verified". The manuscript-cited note Arithmetic-copy-budgets extends this note and uses its traversal (its lines 3, 19). `research/INVENTORY.md` (line 1839) records Grammar-height as a dependency that the earlier audit took from the manuscript text without auditing the note.
- **Red flags:** none found. I followed the proofs of claims (1) and (2) step by step: the affine identity $D^t((N-D)z+c)=N^t((N-D)x+c)$; $|(N-D)x+c|\le3^\ell(x+1)$; the three doubling events (terminal needs $h\ge1$, i.e. $x_0\ge1$; reuse; first power closure with $t\ell\le h+P_0+2\ell$); the event count $a+(c-a+1)+p=g-a+1\le g$; the cycle case (base length $<n$). Both codewords have all prefix slopes $>1$ ($3/2,9/4,27/8,27/16$ and $3/2,9/4,9/8,27/16$); $1274/31>41$ gives 42 rules. `grammar_height.js` re-run under node gives output identical to `grammar_height_results.json`. Claim (3) and the realization argument for $W_k$ were read, not checked in detail. The statement in the manuscript matches the note.
- **Triage class:** Paper proof, not audited (unconditional; reproduced in the manuscript).
- **Priority for a full audit:** high — it is the source of a manuscript theorem (tex 2686) and of the cited note Arithmetic-copy-budgets, and it has no audit report.

### Growing-peak-overlap.md (183 lines)
- **Kind:** proof note with an exact checker; dated 16 December 2026.
- **Subject:** overlap of the $S$-rough parts of the shifted even peaks inside a window of $r$ peaks; consequence that almost all height mass sits on prime powers exclusive to one peak of its window when $r=o(\sqrt T)$; a CRT family showing that the full overlap has no linear budget.
- **Main claims:** (1) carry bound between arbitrary peaks: $B_{ij}=C/3^{d_{j-1}}\le(2^E-1)3^{O-d_{j-1}}$ and $\gcd(q_i,q_j)\mid B_{ij}$ [proved in note]; (2) block identities $L_2\mid M\mid\prod\gcd\mid\prod B_{ij}$, $U=L/L_2$, $\log_2(P/U)\le2C_{\rm block}$ [proved in note]; (3) partition and sliding-window bounds (1), (2) with coefficients $\lfloor r^2/4\rfloor$, $r(r^2-1)/6$ etc. [proved in note]; (4) for $r=o(\sqrt T)$: $\sum\log_2u_i/A\to1$ on a hypothetical divergent orbit or high cycles [conditional on Global-peak-novelty §§1–2, hence on Evertse 1984 Theorem 2]; (5) §4 CRT family with $\log_2(P/L)/n\ge|D|/4\to\infty$ although all adjacent gcds are 1 [proved in note; varying seeds, open paths].
- **External inputs:** Global-peak-novelty.md ($T\to\infty$ and the smooth-mass bound), which imports Evertse 1984 Theorem 2 through Peak-rough-separation.md eq. (4); Peak-clock-amortization.md.
- **Lean:** `ColoredCarry/EvenCharge.lean` names this note (line 45, "the elementary shifted-carry bounds used in Ordinary-time-prime-spacing and Growing-peak-overlap"). Its theorems `evenCharge_endpoint`, `evenCharge_nonneg`, `evenCharge_pos`, `evenCharge_bound`, `evenCharge_common_bound` give the shifted-carry identity $2^n(x_n+1)=3^s(x+1)+\text{charge}$, positivity when an even input occurs, and the bound charge $\le3^n-2^n$. This is an **ingredient with a weaker conclusion** than claim (1): the note's bound $(2^E-1)3^{O-d_{j-1}}$ (which drops the last odd run and separates even and odd counts) is not in Lean, and neither are claims (2)–(5). The note itself says "No new Lean verification" (line 174). It must not be recorded as Lean-backed.
- **Manuscript:** not in the manuscript. Cited by Totient-order-budget.
- **Red flags:** none seen on a triage reading. Checked by hand: the shifted step $2X'=3^wX+(1-w)$ and the carry expansion; the valuation bookkeeping for $M$, $L_2$, $U$; the pair-counting coefficients $(a+1)(m-a-1)$ and $(a+1)(m-a-2)$ and their sums $r(r^2-1)/6$, $r(r-1)(r-2)/6$; in §4 the identity $8^iX_i=9^iX_0+9(9^i-8^i)$, $M_d\ge8^{d-1}$, contribution $\ge3K/4$. `growing_peak_overlap.js` re-run under node gives output identical to the stored JSON. Not checked: the limit statement of §3 beyond the one-line estimate $\ell r^2/(2T)\to0$.
- **Triage class:** Conditional (Evertse 1984 Theorem 2, via Global-peak-novelty and Peak-rough-separation) — the finite inequalities (1)–(3), (5) are elementary paper proofs with only an ingredient in Lean.
- **Priority for a full audit:** medium — a Lean module names it, so the difference between the Lean statement and the note's sharper bound should be recorded by an auditor; nothing in the manuscript depends on it.

### Heterogeneous-motif-position-bounds.md (90 lines)
- **Kind:** proof note with exact arithmetic certificates; dated 14 December 2026.
- **Subject:** for hypothetical integer cycles in which every even run is single: a clock for a repeated word $M^t$ of expanding runs with arbitrary labels, and a position-sensitive bound on the odd count leading to lower bounds on the number $b$ of contraction stretches.
- **Main claims:** (1) $D^t\mid Lx+c$ and $2^{tk}\le3^S(x+1)$ for a legal integral segment $M^t$; hence $Q\log2\le qH(x)$, $H(z)\le hH(x)$ with $(q,h)=(5,4)$, $(15/7,16/7)$, $(5/4,7/4)$ for $t\ge2,3,8$ [proved in note]; (2) envelopes $f(i,p)$, $g(i,p)$ and $s<K_{\rm pos}(b,d;q,h)H_*$ [proved in note, relying on the decomposition and constants "as before" from the two earlier notes]; (3) table of minimum $b$ for $d\le40$ exceptional blocks (e.g. 680 at $d=2$, 209 at $d=20$ for $t\ge2$) [computational + conditional on the determinant-gap implication]; (4) "One exceptional repeated heterogeneous motif, even with only two copies, permits no $b\le705$" [from the table rows $d\le1$]. The note says explicitly that the stronger pair $(15/7,16/7)$ at $t=2$ is *not* proved.
- **External inputs:** Sparse-expansion-defects.md (the implication "$b\le705$ and $s<KH_*$ with $K\le4\cdot10^{15}$ is impossible", which itself uses Bařina's verification to $2^{71}$, two determinant brackets and Rhin's bound as quoted by Simons–de Weger; "Those external results were not reproduced", line 63); Repeated-expansion-blocks.md ($B$-chain clock, $\mu$, $\nu$, $y_{\min}\ge15$).
- **Lean:** none found ("No novelty or kernel-verification claim", line 3; Grep for "motif" in `lean/ColoredCarry`: no hit).
- **Manuscript:** **yes, although the note is not cited by name.** The subsection "Repeated heterogeneous motifs and position-sensitive bounds", tex lines 1216–1246, reproduces claims (1)–(3): same identities, same pairs $(q,h)$, same envelopes, same $K_{\rm pos}$, and the table for $d=1,2,5,10,15,20$ with the same values; it cites only the script `motif_position_bound.js`. The cited note Reduced-shift-anchors follows this note. `research/INVENTORY.md` (line 1841) lists it as a dependency taken from the manuscript text without an audit of the note.
- **Red flags:** none found. Checked: derivation of the first clock from $k\ge S$; the pairs $(q,h)$ are exactly $t/(t-8/5)$ and $1+\tfrac35q$ (so they rest on $\log_23<8/5$); $z+1\le(N/D)^t(x+1)$ from $0<p\le1$; $\log_89=1.056642<317/300=1.056667$ (margin $2.5\cdot10^{-5}$) and $\log_34<631/500$; $U<V/2+2Q$ from $\Lambda<P/15$ (factors $0.4367<1/2$, $1.5034<2$); slot weights $\tfrac54$ and $\tfrac92q$ from $\log8>2$, $\log2>2/3$. `motif_position_bound.js` re-run under node (6 s) reproduces every number of the table (all nine rows, four columns) and the counts 331 / 2979 / 66474 / 993 / 120 / 1844 / 532. Not checked in detail: the grid-path argument (padding and monotonicity in $b$) and everything imported from the two earlier notes.
- **Triage class:** Conditional (Sparse-expansion-defects determinant-gap implication, i.e. the $2^{71}$ verification and Rhin's bound; single-even-run restriction).
- **Priority for a full audit:** high — it is the source of manuscript lines 1216–1246 and of the cited note Reduced-shift-anchors, and has no audit report.
