# Reference task collection and solved task catalog

This project provides reference statements and proofs for a small educational mathematical-reasoning task collection. The prompts below are *informal mathematical specifications*; the linked Lean files contain their explicit types, domains, and reference solutions.

**Scoring rule:** a generated answer is accepted only if it compiles against the same pinned toolchain and proves the intended claim without adding unapproved assumptions. A tactic sequence that compiles after accidentally changing the target does **not** count as a correct answer.

## Algebra (A01–A07)

| ID | Informal task | Reference | Reviewer focus |
| --- | --- | --- | --- |
| A01 | Expand `(x+y)²` for arbitrary real `x,y`. | `Algebra.square_of_sum` | Universal vs concrete identity |
| A02 | Factor `x³-y³`. | `Algebra.difference_of_cubes` | Correct sign and cubic coefficients |
| A03 | Complete the square for `x²+px+q`. | `Algebra.complete_square` | Exact coefficient `p/2`, not a numerical approximation |
| A04 | Prove a quadratic equation is equivalent to the completed-square equation. | `Algebra.quadratic_equation_iff` | Both implications, no lost solutions |
| A05 | Prove `2xy≤x²+y²` over all reals. | `Algebra.two_term_square_bound` | Sum-of-squares certificate |
| A06 | Prove the two-dimensional Cauchy–Schwarz inequality. | `Algebra.cauchy_schwarz_two` | Exact determinant identity |
| A07 | Find **all** real solutions of `(x-2)(x+3)=0`. | `Algebra.factored_equation_iff` | Include both roots, both directions |

## Affine functions (F01–F05)

| ID | Informal task | Reference | Reviewer focus |
| --- | --- | --- | --- |
| F01 | Define the line of slope `s` through a known point. | `Affine.throughPoint` | Point-slope form, fully explicit parameters |
| F02 | Prove it passes through its anchor. | `Affine.passes_through` | Correct base point substitution |
| F03 | Prove the output difference equals slope × input difference. | `Affine.difference_rule` | Holds for arbitrary two x-values |
| F04 | Re-anchor the same line at any known point. | `Affine.reanchor` | Equivalent parameterizations |
| F05 | Prove weighted affine interpolation. | `Affine.interpolation` | Universal real weight, not only `0≤t≤1` |

## Coordinate geometry (G01–G05)

| ID | Informal task | Reference | Reviewer focus |
| --- | --- | --- | --- |
| G01 | Define signed doubled triangle area by coordinates. | `Geometry.doubleArea` | Determinant sign convention |
| G02 | Swap the last two vertices. | `Geometry.swap_vertices` | Orientation flips sign |
| G03 | Translate every vertex and prove invariance. | `Geometry.translation_invariant` | No accidental origin hypothesis |
| G04 | Uniformly scale every vertex. | `Geometry.scale_squared` | Quadratic scaling factor |
| G05 | Apply a horizontal shear to all vertices. | `Geometry.shear_invariant` | Preserving determinant under shear |

## Combinatorics and probability (P01–P05)

| ID | Informal task | Reference | Reviewer focus |
| --- | --- | --- | --- |
| P01 | Build an exact sample space for two six-sided dice. | `Dice.outcomes` | Ordered, equiprobable pairs |
| P02 | Establish the complete sum distribution 2 to 12. | `Dice.sum_two_card` ... `sum_twelve_card` | Correct counts across full range |
| P03 | Show the distribution counts add to 36. | `Dice.all_sum_counts_total` | Exhaustive normalization |
| P04 | Compute the probability of rolling sum seven. | `Dice.probability_seven` | Exact `ℚ`, not floating point |
| P05 | Count at-least-one-six outcomes. | `Dice.at_least_one_six_card` | Inclusion–exclusion, no double-counting |

## Proof auditing (R01–R05)

| ID | Invalid claim to detect | Corrected theorem / counterexample |
| --- | --- | --- |
| R01 | Every real number is idempotent under squaring. | `Audit.not_every_real_idempotent` |
| R02 | Squaring preserves arbitrary real order. | `Audit.square_not_globally_monotone`, `square_monotone_nonneg` |
| R03 | `ab=0` implies `a=0`. | `Audit.zero_product_left_only_false`, `zero_product_correct` |
| R04 | `x²=y²` implies `x=y`. | `Audit.square_not_injective_on_reals`, `equal_squares_correct` |
| R05 | A zero denominator can be cancelled. | `Audit.division_by_zero_cancellation_false`, `division_cancellation_correct` |
| R06 | `x²=1` implies only `x=1`. | `Audit.square_one_positive_only_false`, `square_one_correct` |

There are 28 task groups: 7 algebra, 5 affine, 5 geometry, 5 probability, and 6 proof-audit groups. Object-definition tasks and multi-declaration tasks are included. This is distinct from the 81 named theorem declarations in the source.

For P01 and all probability tasks, uniform independent dice are a modeling assumption. For G01–G05, the formal object is signed doubled area, not unsigned Euclidean area. R02's nonnegativity condition is a sufficient repair, not a claim that it is necessary for each pair.

## Suggested experiment protocol for evaluating AI-generated proofs

1. Present only the informal task and the required Lean declaration, keeping the reference proof hidden.
2. Freeze the Lean toolchain, Mathlib revision, and visible available imports.
3. For generated code, record: compile status, correctness of formal theorem statement, additional assumptions, use of `sorry`/`admit`, and whether all requested cases are covered.
4. Compare a submitted theorem against the *specification*, not merely against a successful compiler run.
5. Store a human-readable reason for every rejection with the smallest reproducible example.
6. Re-run the same task with a second evaluator to assess rubric consistency.

The reference solutions are public, so these tasks are not a held-out benchmark. Any future model experiment must disclose access to the repository, prompts, model/version, sampling settings, attempts and tool budget. No model scores or reviewer agreement have been measured here. See [calibration cases](CALIBRATION_CASES.md).

For an honest portfolio demonstration, explain that the examples and reference solutions were initially generated with AI assistance and require personal code review and successful Lean compilation before submission as verified work.
