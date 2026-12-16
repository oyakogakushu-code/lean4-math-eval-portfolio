# An Educational Lean 4 Portfolio for Mathematical Claim Review

**Status:** AI-assisted technical-note draft for portfolio review. Not a submitted paper, peer-reviewed publication, new-theorem claim, or completed model-evaluation study.

## Abstract

This portfolio connects elementary mathematical specifications to explicit Lean 4 statements and reference proofs. Five modules cover algebra, affine functions, signed coordinate area, exact finite probability, and false-claim auditing. At main revision 247f48c, the source contains 81 named theorem declarations; a task catalog selects 28 groups. The principal artifact is an inspectable collection of statements, proofs, counterexamples and review criteria. A four-dimension rubric distinguishes statement fidelity, proof acceptance, coverage and reproducibility. Eight synthetic calibration cases illustrate decisions without claiming empirical model performance. A successful GitHub Actions build establishes compilation at a recorded revision. Mathematical novelty, independent human review and educational effectiveness are not established.

## 1. Scope and contribution

The underlying identities, inequalities, determinant properties and dice counts are established mathematics. Their formalization is used to make assumptions and failure modes visible to a reviewer. The contribution claimed here is the organization of an educational reference portfolio and a proposed review procedure.

The work targets three concrete activities:

1. Translate informal tasks into propositions with explicit domains and quantifiers.
2. Distinguish a proof of the requested claim from a proof of an easier or altered statement.
3. Refute false universal claims and state sufficient repairs explicitly.

This note does not claim novelty over existing formalization libraries or evaluation frameworks. A systematic literature review and suitability check with a publication venue remain necessary before external submission.

## 2. Artifact inventory

| Module | Named theorems | Focus |
| --- | ---: | --- |
| Algebra | 19 | Symbolic identities, square completion, lower bounds, two-dimensional Cauchy–Schwarz, roots |
| AffineFunctions | 12 | Point-slope functions, re-anchoring and interpolation |
| CoordinateGeometry | 11 | Signed doubled area, translation, vertex order, shear and scaling |
| FiniteProbability | 23 | Counts and rational probabilities for two six-sided dice |
| ProofAudits | 16 | False claims, refutations, repaired statements and boundary checks |

The 81 declarations include examples, wrappers, converse directions and specification checks. They are not 81 independent discoveries. The 28 task groups include definition tasks and groups spanning several declarations.

## 3. Three specification-sensitive examples

### Squaring and order

The claim that x≤y implies x²≤y² for all real x,y is false: x=-2 and y=1 refute it. Requiring 0≤x is a sufficient repair because x≤y then also gives 0≤y. Requiring only 0≤y is insufficient, as x=-1,y=0 shows.

The repair is a separate theorem, not a successful proof of the original false target. The nonnegativity assumption is not asserted to be necessary for every individual pair; for example x=-1,y=2 also satisfies the desired square inequality.

### Signed area

The formal definition is the determinant
D(A,B,C)=(Bx-Ax)(Cy-Ay)-(By-Ay)(Cx-Ax).
Exchanging B and C negates D, while translation and horizontal shear preserve it; uniform scaling by t multiplies it by t², including t=0.

Unsigned geometric area is conventionally |D|/2. The current module proves properties of D; it does not derive a general Euclidean area theory. A reviewer must not silently replace signed by unsigned area.

### Finite probability

The sample space is `Fin 6 × Fin 6`, with face labels shifted to 1 through 6. The model assigns equal weight to all 36 ordered outcomes, representing fair independent dice. Exact finite counting yields P(sum=7)=1/6 and P(at least one six)=11/36.

Uniformity is a model assumption, not a conclusion that can be established from the sample-space cardinality or from physical dice observations. The implementation uses finite sets and rational arithmetic rather than simulation or a general measure-theoretic probability model.

## 4. Proposed evaluation procedure

For a true claim, freeze the target statement and available imports, then check statement fidelity, compilation without admitted holes, all requested cases and reproducibility. For an intentionally false claim, assess a concrete refutation, then score any repaired theorem separately.

An unexecuted compilation check is NOT RUN and leads to Unable to verify. A known change to the requested target or a mathematical counterexample warrants rejection. The [rubric](EVALUATION_RUBRIC.md) and [calibration cases](CALIBRATION_CASES.md) describe these distinctions.

No candidate-model experiments have been run for this note. A future study must disclose model/version, prompts, tools, attempts, resource limits, data access and raw decisions. Because reference solutions are public, this collection must not be advertised as an unseen evaluation set.

### From examples to a researchable question

Can a specification review catch false accepts among proofs that compile as written, without rejecting correct reformulations? The [controlled examples and pilot protocol](../research/PROTOCOL.md) fix the comparison, error categories, denominator and reviewer adjudication before collecting model answers. An added lower bound of 1 excludes x = 0, y = 1 even though the narrowed theorem is true. Another candidate uses contradictory premises, while a positive control changes only the order of hypotheses.

[MiniF2F](https://arxiv.org/abs/2109.00110) benchmarks formal theorem proving, [ProofNet](https://arxiv.org/abs/2302.12433) includes undergraduate autoformalization, and [ProofNetVerif / ProofNet# / RLM25](https://aclanthology.org/2025.emnlp-main.907/) directly addresses evaluation of formal-statement equivalence. Our proposed use is narrower: explain educationally meaningful changes to assumptions and models using small, auditable counterexamples. No performance gain or priority claim follows from these fixtures.

## 5. Reproducibility and trusted assumptions

Main revision [247f48c](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/commit/247f48c8676eb01f9d6d5df2c3ee0ea3ce4c58ec) passed [Actions run #12](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/actions/runs/47353580773) on 2026-12-04 UTC. Lean and Mathlib are specified at v4.35.0. The root imports all five modules.

Historical main did not include a committed manifest. This update commits the exact manifest printed by that successful job; the lockfile and fixtures must pass CI on the new revision. The token-based CI check for proof holes and custom axioms is conservative, not a transitive axiom audit. Successful compilation does not establish informal specification fidelity, independent authorship or universal reliability of an external system. See the [verification record](../STATIC_REVIEW.md).

## 6. Human and AI roles

The initial proof scripts and this technical-note draft were produced with AI assistance. Repository comments record that the owner selected square-monotonicity specification checks. No additional independent authoring, complete personal review, external review or local compilation is claimed here.

Before using the artifact in an interview or publication, the owner should be able to explain the selected statements, counterexamples, proof methods and limits in their own words. A reviewer should record any corrections separately from AI-generated suggestions.

## 7. Publication readiness

Before submission: finish mathematical and independent specification review, lock dependencies, build the final revision, freeze a release, check citations and venue scope, and settle authorship and AI-use disclosure. Publish only project material explicitly selected for release; unrelated chat histories, applicant data and private correspondence are outside this artifact.

This note is suitable for discussion as an educational formalization and evaluation-method artifact. Acceptance by any archive or journal has not been established.

## Artifact references

- [Source repository](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio)
- [Task catalog](TASKS.md)
- [Evaluation rubric](EVALUATION_RUBRIC.md)
- [Calibration cases](CALIBRATION_CASES.md)
- [Lean toolchain file](../lean-toolchain)
- [Mathlib dependency specification](../lakefile.toml)

These artifact references support traceability within this portfolio. They are not a completed survey of related research.
