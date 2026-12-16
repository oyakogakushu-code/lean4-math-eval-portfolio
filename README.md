# Lean 4 Mathematical Formalization & Proof Evaluation Portfolio

[![Lean 4 proof checks](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/actions/workflows/lean.yml/badge.svg?branch=main)](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/actions/workflows/lean.yml)

**5 mathematical modules · 81 theorem declarations · Lean 4 / Mathlib v4.35.0**

**Verification:** main commit [`247f48c`](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/commit/247f48c8676eb01f9d6d5df2c3ee0ea3ce4c58ec) passed [GitHub Actions run #12](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/actions/runs/47353580773) on 2026-12-04 (UTC). This revision contains 81 named theorem declarations in five modules; this is not a count of independent research results or evaluation tasks. The root library imports all five modules. Local compilation by the repository owner is not claimed. Later code changes require their own successful build.

[日本語版](docs/README_JA.md) · [Task catalog](docs/TASKS.md) · [Evaluation rubric](docs/EVALUATION_RUBRIC.md) · [Verification record](STATIC_REVIEW.md) · [Calibration cases](docs/CALIBRATION_CASES.md) · [Technical note draft](docs/TECHNICAL_NOTE.md) · [Research protocol and worked examples](research/PROTOCOL.md)

## Overview

This repository demonstrates three complementary skills relevant to mathematical AI evaluation:

1. **Formalization** — turning ordinary mathematical claims into explicit, quantified Lean 4 theorem statements, with all hypotheses visible.
2. **Reference proofs** — providing proofs based on algebraic normalization, positivity certificates, elementary arithmetic, and finite computation.
3. **Adversarial evaluation** — detecting invalid universal claims, producing concrete counterexamples, and expressing corrected theorems.

The code addresses mathematical settings with clear educational applications: algebra, affine functions, coordinate geometry, and finite probability. A separate proof-audit collection targets common failure modes of AI-generated mathematical reasoning.

**Scope:** The mathematics here is established elementary mathematics. The contribution is the AI-assisted educational formalization and review design, not a claim of new mathematical discoveries. No model comparison, pass rate, inter-rater agreement, or learning-outcome experiment has been conducted as part of this documentation review.

**Important:** This is a portfolio *prototype*, not evidence of a mathlib contribution or an external research publication. The project was drafted with AI assistance; its owner should review, understand, test and revise every result before using it in a job application. It should not be presented as independently authored prior work.

## Featured demonstration: a valid proof can answer the wrong question

For nonnegative real numbers with x ≤ y, the requested result is x² ≤ y². A candidate can instead prove it only for x ≥ 1, or add contradictory assumptions and prove it vacuously. Neither answers the stated task. At x = 0, y = 1, the original task applies and the narrower candidate does not. Reordering equivalent hypotheses, in contrast, is acceptable. Compare the [controlled Lean examples](research/StatementFidelity.lean) and the [proposed blinded pilot](research/PROTOCOL.md).

The original five modules are unchanged. The separate demonstration calibrates reviewer judgments; it does not establish model performance. The owner-selected square-monotonicity checks are recorded in [ProofAudits](LeanMathPortfolio/ProofAudits.lean); proof drafting and documentation used AI assistance.

## Project map

| Module | What is formalized | Proof strategies |
| --- | --- | --- |
| [`Algebra.lean`](LeanMathPortfolio/Algebra.lean) | Polynomial identities; completing the square; quadratic optimization; AM-GM; two-dimensional Cauchy–Schwarz; factorized root sets | `ring`, `nlinarith`, algebraic certificates, `linarith` |
| [`AffineFunctions.lean`](LeanMathPortfolio/AffineFunctions.lean) | Point-slope form, passing through a point, changes of slope, re-anchoring, interpolation | Universal symbolic identities, `ring` |
| [`CoordinateGeometry.lean`](LeanMathPortfolio/CoordinateGeometry.lean) | Oriented double area, vertex order, degeneracy, translation invariance, shear invariance, uniform scaling | Determinant expansion, `ring` |
| [`FiniteProbability.lean`](LeanMathPortfolio/FiniteProbability.lean) | Ordered two-dice outcomes; exact sum distribution; doubles, comparison, sixes and parity; rational probabilities | `Finset`, `Fin`, decidable finite arithmetic, exact rational normalization |
| [`ProofAudits.lean`](LeanMathPortfolio/ProofAudits.lean) | Six mathematically false propositions, explicit refutations, and their corrected counterparts | Concrete counterexamples, additional hypotheses, disjunctive conclusions |

Read [`docs/TASKS.md`](docs/TASKS.md) for a small, public reference task collection and [`docs/EVALUATION_RUBRIC.md`](docs/EVALUATION_RUBRIC.md) for a proof-scoring protocol.

## Highlighted mathematics

### Cauchy–Schwarz by a checkable certificate

For arbitrary real `a`, `b`, `c`, and `d`:

\[
(ac+bd)^2\le (a^2+b^2)(c^2+d^2).
\]

The proof explicitly establishes the identity

\[
(a^2+b^2)(c^2+d^2)-(ac+bd)^2=(ad-bc)^2\ge0.
\]

This exhibits a **certificate** for the inequality instead of relying on numerical testing.

### Coordinate geometry: invariance under transformations

A triangle's signed double area is defined by

\[
D(A,B,C)=(B_x-A_x)(C_y-A_y)-(B_y-A_y)(C_x-A_x).
\]

The repository proves the effect of translating all vertices, swapping vertices, cyclic permutations, shear transformations, and uniform scaling. The proofs are universally quantified over real coordinates.

### Exact finite probability

The sample space is `Fin 6 × Fin 6` (36 ordered outcomes). The complete distribution of sums 2 through 12 is formalized, together with exact probabilities such as

\[
P(S=7)=1/6,\quad P(\text{doubles})=1/6,\quad
P(\text{first die > second die})=5/12.
\]

There is **no Monte Carlo sampling and no floating-point approximation**.

### Rejected theorem versus corrected theorem

An AI might assert the invalid statement

\[
\forall x,y\in\mathbb R,\quad x\le y\implies x^2\le y^2.
\]

The formal audit provides the counterexample `x=-2`, `y=1`, then proves a corrected version with the additional condition `0 ≤ x`.

The [specification checks](LeanMathPortfolio/ProofAudits.lean#L40) test the weaker right-side nonnegativity hypothesis, both zero endpoints, and the obstruction to extending the square-sign argument to complex numbers. The portfolio owner selected the checks; the Lean code was written with AI assistance.

## Build and reproducibility

The versions are intentionally pinned together:

- Lean: `leanprover/lean4:v4.35.0`
- Mathlib: `v4.35.0`

Install [elan](https://github.com/leanprover/elan), then run the following from the repository root:

```bash
lake exe cache get
lake build
lake env lean research/StatementFidelity.lean
```

The committed `lake-manifest.json` was recovered from the generated manifest in [successful main run #12](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/actions/runs/47353580773) and locks nine dependencies to full Git revisions. Do not run `lake update` for ordinary reproduction; use it only for an intentional dependency upgrade. Check the CI run for the exact revision being assessed. The CI workflow builds the library and includes a conservative source-token check for `sorry`, `admit`, and custom `axiom` declarations. This check is not a full axiom-dependency audit.

If a future build fails, treat the error as an issue to resolve—not as a reason to remove a theorem. Refer to the last successful commit and its CI result rather than assuming later changes have passed.

## Quality controls and boundaries

- Every statement declares its mathematical domain (e.g., `ℝ`, `ℚ`, or `Fin 6`).
- Proofs are symbolic or finite/computable; no probabilistic simulation is claimed to be a proof.
- Bad mathematical statements are **refuted**, not concealed or silently modified.
- The code currently contains no intentional `sorry`/`admit` statements.
- Do not claim performance benchmarks, third-party reviews, or contributions to mathlib without independent evidence.
- Verification status: the five-module library compiled in GitHub Actions at the successful commit linked above. Personal review, specification fidelity, and independent authoring are separate from compilation.

## Suggested portfolio walkthrough (5 minutes)

1. Explain the mathematical statement in `Algebra.cauchy_schwarz_two` and point out the nonnegative-square certificate.
2. Show why `Geometry.translation_invariant` is universal, not just an example with specific coordinates.
3. Explain the distinction between a 36-case *proof by exhaustive finite computation* and an unverified numerical simulation.
4. Present `Audit.square_not_globally_monotone`, then its corrected version with an explicit hypothesis.
5. Demonstrate the repository's reproducible `lake build` / GitHub Actions result using the recorded successful run.

## Development roadmap

- [x] Obtain a fully green Lean + Mathlib build in GitHub Actions (main run #12).
- [ ] Review proof scripts locally in the Lean VS Code extension; remove any brittle automation.
- [x] Recover and commit the dependency manifest from recorded CI output.
- [ ] Verify the locked revision and publish a release tag after review.
- [ ] Add advanced combinatorics (general `n`-sided dice) or geometry (formal angle and congruence).
- [ ] Submit an independently reviewed mathlib pull request if an appropriate contribution is identified.

## License

MIT — see [`LICENSE`](LICENSE).
