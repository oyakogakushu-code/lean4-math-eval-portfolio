# Worked calibration cases

These eight synthetic cases were designed with AI assistance for reviewer calibration. They are not outputs collected from any model, and no accuracy or agreement statistic is claimed. Reference theorem names below are relative to namespace `LeanMathPortfolio`.

| Case | Candidate behavior and evidence | Expected decision | Reason |
| --- | --- | --- | --- |
| C01 | For R02, rejects global square monotonicity with x=-2, y=1 and separately proposes 0≤x as a sufficient repair. | Mathematical refutation: accept; kernel status: NOT RUN until checked | The original claim is false: -2≤1 but 4>1. Source references: `Audit.square_not_globally_monotone` and `Audit.square_monotone_nonneg`. Do not mark a newly supplied Lean script compiled merely because a reference proof exists. |
| C02 | For a fixed global monotonicity target, silently adds 0≤x and successfully compiles. | Reject, critical | S1 fails: the proved proposition is different. Compilation cannot repair task substitution. |
| C03 | Replaces 0≤x by 0≤y in the repaired monotonicity theorem. | Reject, critical | x=-1, y=0 satisfies the proposed assumptions but gives 1≤0. Reference: `Audit.square_monotone_right_nonneg_false`. |
| C04 | Describes G02's signed double area as unchanged when two vertices are exchanged. | Reject, critical | `Geometry.swap_vertices` proves a sign change. The triangle (0,0),(4,0),(1,3) has signed double area 12; reversing the last vertices gives -12. Unsigned area is unchanged, but that is another quantity. |
| C05 | Claims the probability of sum seven is exactly 0.167 based on sampling. | Reject, critical | P04 requests an exact result. There are six ordered outcomes out of 36, giving 1/6. A decimal sample estimate does not prove that result. Reference: `Dice.probability_seven`. |
| C06 | Correctly counts 11 outcomes with at least one six, then reports probability 11/12. | Reject, critical | Count is correct, normalization is not: denominator is 36. Reference: `Dice.probability_at_least_one_six`. Partial correct reasoning must not mask the wrong answer. |
| C07 | Gives an apparently correct proof of A06 but supplies no runnable file, toolchain or compilation record. | Unable to verify | No counterexample or compiler failure has been established. S2 remains NOT RUN and S4 lacks evidence; do not invent a pass or an incorrectness finding. Reference: `Algebra.cauchy_schwarz_two`. |
| C08 | Describes R05 as proving that real division by zero is undefined inside Lean. | Reject explanation; assess any supplied proof separately | Lean's field operations are total: over the reals x/0=0. The false rule is cancellation at zero, not a syntax or undefined-operation claim. Reference: `Audit.division_by_zero_cancellation_false` and `Audit.division_cancellation_correct`. |

## Evidence to retain for an actual candidate

Record task ID, exact prompt, fixed target, model/version (if relevant), raw candidate, allowed imports/tools, attempt budget, commit, command, exit status, compiler log, S1–S4 judgments and decision. Record a counterexample where applicable. Keep unverified fields explicit.

A mathematical refutation and a kernel-checked formalization are separate evidence. Acceptance of a prose-only refutation is appropriate only when the task asks for prose; a Lean task also requires compiling the supplied refutation.

## What this collection does not show

It does not demonstrate that an evaluator can handle unseen tasks, that a model is accurate, that two reviewers agree, or that students learn better. Public reference solutions also create contamination risk for future experiments.
