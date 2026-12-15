# Collatz as a database of questions

Start with a join. In the sample, the trace beginning at 27 ends at 1,822 after 40 shortened steps. Other traces supply the missing edges. The combined graph gives the first arrival at 1 after 70 steps. The observation still ends at position 40. Keeping these two facts distinct lets us ask what new information came from joining the data.

[Schema](../experiments/collatz_schema.sql) · [Data and 14 checked SQL queries](../experiments/build_collatz_db.py) · [Rule generator and proofs](Inverse-rules.md) · [A conditional obstruction from a functional dependency](Seven-adic-rule.md).

## What would be worth asking?

The method names below sketch a query interface. The implementation is a local SQLite example. All counts use one clock, with $x/2$ on even inputs and $(3x+1)/2$ on odd inputs.

| Question | Possible call | What the answer must include |
| --- | --- | --- |
| Where do two starts first agree at the same time? | `merge(1462,1463,synchronous=true)` | Both reach 1,235 at position 5. An asynchronous merge would need two positions. |
| Can other starts complete my trace? | `explainReach(27,1)` | An ordered chain of exact edges. All 54 unfinished traces in this sample can be completed. |
| Which numbers arrive after exactly $k$ steps? | `ancestors(target=3,depth=7)` | 384. Generate inverse steps to prove completeness. Looking up stored incoming edges alone gives a sample. |
| Which measured digits determine the same family of paths? | `explainRule("12")` | Two ternary digits read from the units place. Require the first to be 1 and the next to differ from 2. |
| Which rules cannot hold at the same target? | `conflict(["DODDDD","DDDODD","DDDDDO"])` | A minimal contradictory subset and a witness after each deletion. |
| Can each branch reach its best count on the same input? | `branches(10,4,2)` | At $m=4\bmod9$ the independent sum is 18 and the true maximum is 16. Every pair of nonconstant groups can maximize together. |
| Can we build rules from a desired compatibility pattern? | `design(["ABC","ABD","ACD","BCD"])` | Four selected groups. Every triple reaches its maxima together, all four cannot. |
| Is closure impossible for every integer? | `obstruction("DOD",5)` | A proof that the end must have a different residue from the start. |
| Does a proposed dependency itself prevent closure? | `checkGapDependency(rows,7)` | A pair of rows violating the dependency, or an obstruction under the common-translation hypothesis in the linked proof. |

An answer should carry its scope. Useful distinctions include a trace prefix, exhaustive enumeration for stated parameters, an exact witness, an impossibility proof and an unresolved query. A missing observation alone cannot justify a negative existential answer.

## What needs an identity?

The sample stores positive integers that occur in data. The transition law describes all positive integers. There is no need to materialize an infinite table.

```mermaid
flowchart TD
    N["integer_state · n"] --> E["step · src → dst"]
    N --> O["orbit · start_n"]
    E --> V["visit · start_n, position"]
    O --> V
    N --> C["compatible · target, word"]
    R["rule · code"] --> P["path · word"]
    P --> C
    P --> M["member · family, word"]
    F["family · name"] --> M
```

Arrows include view dependencies. The SQL declares the actual foreign keys.

| Relation | Key | Constraint or reason for keeping it |
| --- | --- | --- |
| `integer_state` | $n$ | Positive. One identity even when visited many times. |
| `step` | source | At most one outgoing edge. Both ends are integers and the equation must hold. Many sources may share a destination. |
| `orbit` | starting integer | One observed prefix per start under the fixed map. |
| `visit` | start, position | Position zero equals the start. Later positions reference both the preceding visit and its exact edge. A repeated integer is allowed. |
| `rule` | one canonical digit string | A predicate on which targets admit a unit path. The generator explains why this single column suffices. |
| `path` | reverse word | References its prefix and its rule. The insert trigger independently checks the arithmetic. Several words can have the same rule. |
| `family`, `member` | name and (name, word) | A many-to-many relation. The choice of grouping affects the questions we can prove. |
| `target`, `radix`, `modulus` | integer, base, modulus | Probes and coordinate systems for derived views. |
| `question`, `metadata` | question ID, metadata key | Executable examples paired with their coverage. |

Derived views include `orbit_summary`, `distance_to_one`, `digit`, `phase`, `rule_form`, `path_form`, `compatible` and `obstruction`. For a multi-map system the map or clock would join the key of steps, paths and orbits. For multiple independent runs, add a run ID. Neither is needed to disambiguate this sample.

## Which information is lost in a rule?

Write D for doubling and O for $(2y-1)/3$, in traversal order from target to ancestor. The two paths DO and DOD share code `12`. Both require $y=1\bmod3$ and $y\ne7\bmod9$ for all states to be integers coprime to three.

| Word | Reverse endpoint | Can it return to its input? |
| --- | --- | --- |
| DO | $(4y-1)/3$ | Yes, at $y=1$. |
| DOD | $(8y-2)/3$ | No integer solution. |

For example 19 follows DOD through 38 and 25 to 50. The path is legal. Requiring the same integer at both ends gives a contradiction even before solving for it. Modulo five the endpoint is always $y+1$.

This is where complex numbers can help. Store the phase as an exact pair $(m,e)$ representing $\exp(2\pi i e/m)$, with $e=n\bmod m$. On the fifth roots of unity, DOD rotates every legal target by one fifth of a turn. A closed path would have to fix its starting point. The view uses integer arithmetic, so the contradiction needs no floating point tolerance. For this question the phase is a representation of the residue. It adds no independent constraint. Arbitrary complex numbers would require a separate question specifying their role.

More broadly, if $x=(Py-B)/Q$, $\gcd(m,6)=1$, $P=Q\bmod m$ and $B\ne0\bmod m$, then $x-y=-B/Q\ne0\bmod m$. Inserting four D steps or two O steps anywhere in DOD preserves its action modulo five, since each inserted block acts as the identity there. This generates infinitely many excluded words. A word with no obstruction at the tested moduli can still fail closure. The [seven-adic rule](Seven-adic-rule.md) asks how a dependency between different rows can propagate this type of obstruction.

## Try the example

From the experiments directory with Python 3.10+ and SQLite 3.37+ run `python build_collatz_db.py Collatz.sqlite` to create a new file. Omitting the output runs the checks in memory. Enable foreign keys on each new writing connection.

```sql
PRAGMA foreign_keys = ON;
SELECT id, prompt, scope, sql_text FROM question ORDER BY id;

SELECT o.start_n, o.last_position, v.n AS last_seen,
       o.first_one AS directly_observed, d.distance AS certified
FROM orbit_summary o
JOIN visit v ON (v.start_n,v.position)=(o.start_n,o.last_position)
LEFT JOIN distance_to_one d ON d.n=o.start_n
WHERE o.start_n=27;

SELECT word, code, p, q, b, return_target
FROM path_form WHERE word IN ('DO','DOD');

SELECT * FROM obstruction WHERE word='DOD' AND m=5;
```

There are 204 starts, 4,806 recorded visits and 378 distinct integer states. Each trace stops at its first repeat or after 40 steps. The path catalog contains every D/O word through length ten, including the empty word. Its 2,047 words have 813 distinct unit-admissibility codes. A return in `path_form` is an integer fixed point of a word and may repeat a shorter period. The strictly-above-target test is for proper incoming segments and excludes the final equality of a closed path.

The builder checks every question, the affine forms and ten entire proper inverse layers through depth ten, and verifies that invalid example writes fail. The SQLite length and magnitude limits keep intermediate arithmetic exact. They are implementation choices. The Python rule generator uses arbitrary-precision integers.

## From a database question to a Lean statement

Suppose we ask whether the set of admitted targets determines whether a path can return. The [Lean translation](../lean/ColoredCarry/RuleQueries.lean) uses a relation over all positive integers. The SQLite sample helps find examples. The theorems quantify over the mathematical domain.

| Database language | Lean meaning here |
| --- | --- |
| A proposed path | A `Pattern` has a positive length and forward parity labels. The inverse word is read backward. |
| A row with a path, target and ancestor | `Segment p y x` says that starting at $x$ follows the labels and reaches $y$ in that many steps. |
| Project away the ancestor, retaining positive inputs coprime to three | `Admits p y` asserts that such an $x$ exists. |
| Require the ancestor and target to be the same positive integer | `HasReturn p` asserts that some $y$ realizes `Segment p y y`. |
| A functional dependency from retained columns to an answer | `Determines key question` means equal keys always imply logically equivalent answers. |
| A counterexample to a dependency | Two rows agree on the proposed key and disagree on the answer. |

The order of operations matters. Projecting to admitted targets loses the ancestor. The equality test for a return depends on the relationship between the two ends. With a single path and target the ancestor is unique, but two different paths can admit exactly the same targets and produce different ancestors.

~~~lean
theorem admission_does_not_determine_return :
    ¬ Determines Admits HasReturn

theorem returnKey_determines_return :
    Determines returnKey HasReturn
~~~

These are theorem signatures in the `ColoredCarry.RuleQueries` namespace. The first uses DO and DOD as witnesses. The second works for every nonempty pattern. In the SQL notation $Qx+B=Py$, the pair $(P-Q,B)$ suffices because a positive return is equivalent to $B=(P-Q)y$ for some positive integer $y$. The equivalence uses the existing parity realization theorem, which reconstructs the actual integer steps from the endpoint equation.

The general theorem `determines_iff_lookup` says exactly when a predicate on keys alone can answer a question. This logical existence theorem does not promise an efficient algorithm. The two-column result proves sufficiency, with no minimality claim. The query concerns any positive return, including the known return at 1 and repetitions of shorter periods. The database engine and the SQL parser are outside this formalization.

The [Lean build and axiom audit](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49614465246/job/152792437734) at `a5670df` compiled the new module and audited 1,313 project declarations. Only the allowed standard axioms were reported.

To test a proposed key in the finite sample, group by its columns and look for both answers within a group. For example, the following finds nine mixed groups of nonempty words through length ten.

~~~sql
SELECT code, COUNT(*) AS paths, COUNT(return_target) AS returning
FROM path_form
WHERE word <> ''
GROUP BY code
HAVING COUNT(return_target) > 0 AND COUNT(return_target) < COUNT(*);
~~~

Finding a verified pair can refute a proposed dependency. If the sample contains no pair, the universal implication remains a proof obligation.

## What to study next

A new column earns its place if it distinguishes two objects that previously looked identical **and** changes the answer to a named question. DO and DOD show why we need a path identity for closure. The ten-step example shows why we need a shared target for branch compatibility. A useful next query is to group paths by everything currently measured and find the shortest two paths in a group that disagree on a property we care about. Each such pair gives a test for the next version of the schema.
