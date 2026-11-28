# Lean 4 Mathematical Formalization & Proof Evaluation Portfolio

> **Portfolio project — source release candidate**  
> Mathematical specification, formal reasoning, proof certificates, and adversarial proof auditing.  
> **Verification status:** written for Lean 4 + Mathlib `v4.35.0`; **local compiler execution has not yet been performed**. Upload to GitHub and wait for the green GitHub Actions workflow before claiming that the entire project is machine-checked.

## Overview

This repository demonstrates three complementary skills relevant to mathematical AI evaluation:

1. **Formalization** — turning ordinary mathematical claims into explicit, quantified Lean 4 theorem statements, with all hypotheses visible.
2. **Reference proofs** — providing proofs based on algebraic normalization, positivity certificates, elementary arithmetic, and finite computation.
3. **Adversarial evaluation** — detecting invalid universal claims, producing concrete counterexamples, and expressing corrected theorems.

The code addresses mathematical settings with clear educational applications: algebra, affine functions, coordinate geometry, and finite probability. A separate proof-audit collection targets common failure modes of AI-generated mathematical reasoning.

**Important:** This is a portfolio *prototype*, not evidence of a mathlib contribution or an external research publication. The project was drafted with AI assistance; its owner should review, understand, test and revise every result before using it in a job application. It should not be presented as independently authored prior work.

## Project map

| Module | What is formalized | Proof strategies |
| --- | --- | --- |
| [`Algebra.lean`](LeanMathPortfolio/Algebra.lean) | Polynomial identities; completing the square; quadratic optimization; AM-GM; two-dimensional Cauchy–Schwarz; factorized root sets | `ring`, `nlinarith`, algebraic certificates, `linarith` |
| [`AffineFunctions.lean`](LeanMathPortfolio/AffineFunctions.lean) | Point-slope form, passing through a point, changes of slope, re-anchoring, interpolation | Universal symbolic identities, `ring` |
| [`CoordinateGeometry.lean`](LeanMathPortfolio/CoordinateGeometry.lean) | Oriented double area, vertex order, degeneracy, translation invariance, shear invariance, uniform scaling | Determinant expansion, `ring` |
| [`FiniteProbability.lean`](LeanMathPortfolio/FiniteProbability.lean) | Ordered two-dice outcomes; exact sum distribution; doubles, comparison, sixes and parity; rational probabilities | `Finset`, `Fin`, decidable finite arithmetic, exact rational normalization |
| [`ProofAudits.lean`](LeanMathPortfolio/ProofAudits.lean) | Five mathematically false propositions, explicit refutations, and their corrected counterparts | Concrete counterexamples, additional hypotheses, disjunctive conclusions |

Read [`docs/TASKS.md`](docs/TASKS.md) for a structured formalization benchmark and [`docs/EVALUATION_RUBRIC.md`](docs/EVALUATION_RUBRIC.md) for a proof-scoring protocol.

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

## Build and reproducibility

The versions are intentionally pinned together:

- Lean: `leanprover/lean4:v4.35.0`
- Mathlib: `v4.35.0`

Install [elan](https://github.com/leanprover/elan), then run the following from the repository root:

```bash
lake update
lake exe cache get
lake build
```

`lake update` resolves dependencies and generates `lake-manifest.json` on first setup. Commit that manifest once the first successful build is complete to lock transitive dependencies. The GitHub Actions workflow at `.github/workflows/lean.yml` performs the build and rejects admitted proofs (`sorry` / `admit`).

If the build fails, treat the error as an issue to resolve—not as a reason to remove a theorem. CI should turn green **before** the repository is used as evidence of complete, machine-checked work.

## Quality controls and boundaries

- Every statement declares its mathematical domain (e.g., `ℝ`, `ℚ`, or `Fin 6`).
- Proofs are symbolic or finite/computable; no probabilistic simulation is claimed to be a proof.
- Bad mathematical statements are **refuted**, not concealed or silently modified.
- The code currently contains no intentional `sorry`/`admit` statements.
- Do not claim performance benchmarks, third-party reviews, or contributions to mathlib without independent evidence.
- Test status: static source review performed; **Lean kernel build not yet independently verified in the authoring environment**.

## Suggested portfolio walkthrough (5 minutes)

1. Explain the mathematical statement in `Algebra.cauchy_schwarz_two` and point out the nonnegative-square certificate.
2. Show why `Geometry.translation_invariant` is universal, not just an example with specific coordinates.
3. Explain the distinction between a 36-case *proof by exhaustive finite computation* and an unverified numerical simulation.
4. Present `Audit.square_not_globally_monotone`, then its corrected version with an explicit hypothesis.
5. Demonstrate the repository's reproducible `lake build` / GitHub Actions result once CI passes.

## Development roadmap

- [ ] Obtain a fully green Lean + Mathlib build in GitHub Actions.
- [ ] Review proof scripts locally in the Lean VS Code extension; remove any brittle automation.
- [ ] Add a verified `lake-manifest.json` and first GitHub release tag.
- [ ] Add advanced combinatorics (general `n`-sided dice) or geometry (formal angle and congruence).
- [ ] Submit an independently reviewed mathlib pull request if an appropriate contribution is identified.

## License

MIT — see [`LICENSE`](LICENSE).
