# Applying with the portfolio and preparing a publication

## Current application evidence

The public repository contains five modules and 81 named theorem declarations at main revision 247f48c. [Actions run #12](https://github.com/oyakogakushu-code/lean4-math-eval-portfolio/actions/runs/47353580773) passed for that exact revision on 2026-12-04 UTC. See the [verification record](../STATIC_REVIEW.md) for counts, branch distinctions and limitations.

Use a permalink to the reviewed commit when citing delivered work. Do not cite review-branch material as already merged to main.

## Application wording

> My public AI-assisted Lean 4 portfolio contains 81 named theorem declarations across five modules covering elementary algebra, affine functions, coordinate geometry, finite probability and counterexample-based proof auditing. The recorded main revision passed a GitHub Actions build with Lean 4 and Mathlib v4.35.0. The portfolio includes a 28-group reference task catalog, an evaluation rubric and synthetic reviewer-calibration cases. I distinguish compilation evidence from specification review and independent authorship.

Do not describe 81 declarations as 81 independent discoveries or experiments. Do not claim local builds, personal implementation, external review, professional Lean experience, measured model performance, or mathlib contributions without evidence.

## Before a release

1. Build the exact revision with the recovered, committed `lake-manifest.json`.
2. Review theorem statements and intended tasks, including domains, sign conventions and model assumptions.
3. Personally explain selected proofs and counterexamples; record the work actually done.
4. Obtain an independent specification review.
5. Freeze a release with commit, build link and dependency versions.

With the committed manifest, reproduce with:

```bash
lake exe cache get
lake build
lake env lean research/StatementFidelity.lean
```

Avoid updating dependencies unless an upgrade is intentional. Check CI for the exact revision being cited.

## Publication positioning

Read the [technical-note draft](TECHNICAL_NOTE.md). Present the work as an AI-assisted educational formalization and mathematical-claim review artifact. The mathematics is known; no new theorem, world-first proof, peer-reviewed paper or empirical improvement is claimed.

Before an external submission, verify venue eligibility for this kind of artifact, check the literature and add appropriate citations, complete review, agree authorship and disclose AI assistance. Archive acceptance is not evidence of peer review or mathematical novelty.

## Material for release

Use only explicitly selected project files. Review any proposed agent transcript before release. Do not attach unrelated conversations, students' information, recruitment material, credentials or private correspondence. No external submission is part of this repository update.
