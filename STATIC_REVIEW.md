# Verification record

## Evidence checked on 2026-12-17

The source and GitHub Actions metadata were reviewed with AI assistance. No local Lean build, independent human review, or new model experiment is claimed by this review.

| Revision | Evidence | Scope |
| --- | --- | --- |
| [90e07d3](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/commit/90e07d31a8f462ad25659fc4ee89c2114529deb6) | Initial successful run #7, 2026-11-28 | Historical five-module build; originally 77 named theorems |
| [247f48c](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/commit/247f48c8676eb01f9d6d5df2c3ee0ea3ce4c58ec) | [main run #12, success, 2026-12-04 UTC](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/actions/runs/47353580773) | Five modules, 81 named theorems; includes four square-specification checks |
| [7299822](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/commit/72998222f320240bea28b81822a10d8bca342456) | [PR run #14, success, 2026-12-06 UTC](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/actions/runs/47587602403) | Separate branch for PR #2; not evidence that the refactor is on main |

Successful compilation checks proofs of the propositions actually encoded, subject to the imported environment. It does not establish that a proposition expresses the intended informal task, that a method is novel, or that a person authored or reviewed it independently.

## Recount at main revision 247f48c

| Source module | Named theorem declarations |
| --- | ---: |
| Algebra | 19 |
| AffineFunctions | 12 |
| CoordinateGeometry | 11 |
| FiniteProbability | 23 |
| ProofAudits | 16 |
| Total | 81 |

Counting rule: source lines beginning with `theorem ` in the five module files. Definitions, structures, comments and root imports are excluded. Named wrappers, examples, converse directions and boundary checks are included; the count is not a measure of mathematical novelty or benchmark size.

To reproduce the count:

```bash
git grep -c '^theorem ' -- 'LeanMathPortfolio/*.lean'
```

The [task catalog](docs/TASKS.md) selects 28 task groups, some of which define objects or cover multiple declarations. It is not an exhaustive list of 81 separate tasks.

## Checks and limitations

- The root module imports all five mathematical modules.
- Source inspection found no proof-hole or custom axiom declarations in those files.
- The workflow runs a conservative source-token check. It is not a complete transitive axiom audit; imported standard axioms and computation mechanisms require separate review.
- Lean and Mathlib are specified as v4.35.0.
- Historical main revision `247f48c` did not contain a lockfile. This branch adds `lake-manifest.json` from the exact generated JSON printed by the successful #12 build job (ID 145112086661). All nine Git revisions are pinned; historical success is not evidence that the new branch passed.
- The finite probability model explicitly assumes a uniform distribution on the 36 ordered outcomes; counting does not establish that physical dice are fair.
- The signed-area code defines an algebraic determinant. It does not independently derive Euclidean area axioms or encode angles and congruence.
- The rubric and calibration examples are proposed review materials, not measured evaluator performance.

## Before a release or submission

1. Verify the recovered dependency manifest and the separate research fixtures on the final revision.
2. Run CI for the exact final revision and link the successful run.
3. Complete personal mathematical review and an independent specification review.
4. Freeze a release and record its commit and dependency versions.
5. Describe known mathematics as known; review publication eligibility and disclose AI assistance.
