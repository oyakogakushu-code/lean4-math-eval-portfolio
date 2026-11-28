# Rubric: assessing an AI-generated Lean 4 proof

A model output should be evaluated on the claim it proves, not only its ability to persuade the reader or run tactics. The following dimensions intentionally separate several common failure modes.

## Four independent quality dimensions

| Dimension | Pass | Fail |
| --- | --- | --- |
| S1 — Formal statement fidelity | The encoded proposition has the intended quantifiers, domains, hypotheses and conclusions. | A hypothesis is added, a quantifier is weakened, a special case replaces a general theorem, or a conclusion is omitted. |
| S2 — Kernel-valid proof | Lean accepts the proof in the pinned toolchain, with no admitted proof holes. | The file does not compile, uses `sorry`/`admit`, or relies on an unavailable axiom. |
| S3 — Mathematical coverage | Every branch, edge case, and requested answer is handled. | Missing roots, sign cases, boundary conditions, or omitted events. |
| S4 — Reproducibility and communication | Imports, dependencies and run instructions are complete; the reasoning can be audited. | Missing dependencies, unclear build setup, or unsupported claims of successful verification. |

## Critical failures

Any of the following defeats an otherwise attractive solution:

- The model edits the theorem statement so that the result is easier than the requested claim.
- A counterexample is ignored and an incorrect universal claim is presented as true.
- The proof compiles only by using `sorry`, `admit`, or an undocumented extra axiom.
- The model presents numerical testing or finite samples as proof of an infinite universal theorem.
- An approximate floating-point estimate is represented as exact probability.

## Severity coding for review reports

| Code | Severity | Example | Required action |
| --- | --- | --- | --- |
| C | Critical | Proof target is changed or proof hole admitted | Reject the result |
| M | Major | Missing root in a necessary case split; no proof compilation | Require substantive correction |
| m | Minor | Inconsistent formatting or weak explanatory comment | Edit without changing the mathematics |

## Suggested review record

```text
Task ID: G03
Formal statement fidelity: PASS / FAIL
Kernel check: PASS / FAIL / NOT RUN
Mathematical coverage: PASS / FAIL
Reproducibility: PASS / FAIL
Severity: C / M / m / none
Evidence: file, theorem name, line number, minimal counterexample if any
Decision: Accept / Needs repair / Reject / Unable to verify
Reviewer note: describe the smallest required change
```

**Do not claim kernel verification when the compiler has not actually been run.** Successful source inspection is not equivalent to successful compilation.

## Rejection examples

### Claim: `∀ x y : ℝ, x ≤ y → x² ≤ y²`

Reject: `x=-2`, `y=1` satisfies `x≤y` but `x²=4` and `y²=1`.

Correct repair: require `0 ≤ x`; then `0 ≤ y` follows. The corrected result is formalized as `Audit.square_monotone_nonneg`.

### Claim: `(a*b=0) → (a=0)`

Reject: `a=1`, `b=0` is a counterexample.

Correct repair: conclude `a=0 ∨ b=0`, or require `b ≠ 0` before cancelling. Both corrected statements are formalized.

### Claim: `x²=y² → x=y`

Reject: `x=-1`, `y=1`.

Correct repair: conclude `x=y ∨ x=-y`.

### Claim: sample 1000 simulated dice rolls to prove a probability theorem

Reject as a proof even when the estimate is accurate. Use a finite sample space and exact counting, as in `FiniteProbability.lean`.
