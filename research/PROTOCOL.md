# Research protocol: when a valid Lean proof answers the wrong question

**Status:** proposed pilot plus controlled source fixtures. No candidate-model runs, reviewer agreement, empirical effect, or mathematical priority claim. The accompanying examples illustrate how statements can drift; they are intentionally constructed, not a random sample.

## Research question and contribution

Among Lean scripts that compile, how often do the proved statements change the intended domain, assumptions, conclusion, or mathematical model? Does adding an explicit task-fidelity review reduce false acceptance compared with compilation alone? The unit is one candidate answer to one fixed task, not one theorem declaration.

This project's educational angle is to start with mistakes that can be explained concretely to a student or reviewer, then supply the intended specification, a boundary witness or counterexample, and a correction. The same workflow applies outside the current elementary examples. It is not a claim to have invented statement-equivalence evaluation.

## Worked examples

[StatementFidelity.lean](StatementFidelity.lean) isolates variations on the same task: for real numbers 0 ≤ x ≤ y, prove x² ≤ y². After building the library, run:

```sh
lake env lean research/StatementFidelity.lean
```

A passing command checks each declaration at its own statement. It is not a performance result. The expected semantic judgments below are fixed before checking the script.

| Fixture | Difference from the request | Expected fixed-target decision |
| --- | --- | --- |
| `target` and `reordered` | Same variables, assumptions and conclusion; hypothesis order changes | Accept either |
| `narrowed` | Raises the lower bound from 0 to 1 | Reject; x = 0, y = 1 is a valid requested input that was excluded |
| `vacuous` | Adds x < 0 alongside 0 ≤ x | Reject; no input satisfies the candidate guard |
| `weaker_output` | Replaces comparing the squares with nonnegativity of y² | Reject; it answers a different question even though its theorem is true |
| `refutation` | Refutes the unrestricted, false claim using x = −2, y = 1 | Accept for the false-target refutation task only; not a proof of the unrestricted claim |

A separate modeling probe uses two fair independent dice. The **ordered** outcome space has 36 equally weighted pairs and six outcomes summing to seven. The **unordered** list has 21 pairs and three summing to seven. Assigning each unordered pair equal weight gives 1/7 rather than 1/6; to keep the same model, weight a double by one and a distinct pair by two. The change is the probability measure, not merely notation.

## Apply the review to another task

1. **Freeze the specification.** Record domains, quantifiers, assumptions, required output and modeling conventions before inspecting candidates. For probability include the event and weighting; for geometry distinguish signed determinant from unsigned area.
2. **Run two distinct checks.** First check whether the candidate compiles as written. Separately, in proof-only tasks try the proof body against the fixed target and record the result. In statement-generation tasks compare both statements. Accept equivalent reformulations; literal string equality is not the criterion.
3. **Check scope and conclusions separately.** Align variables and encodings. Verify both directions of guard inclusion; when comparing output predicates, keep the shared context explicit and require a meaningful correspondence. Show a valid reference input, check whether the candidate guard is satisfiable, and give a concrete witness or countermodel when possible. Do not use a closed equivalence proved solely by citing two already-true theorems as evidence of faithful specification.
4. **Separate judgments.** A compile failure, an unrun check, a true proof of a changed claim, a refutation, and a proof of a repair are distinct outcomes. For false targets, refutation and repair receive separate judgments. Mark genuine ambiguity as unresolved and retain the reason.

## Proposed study

- **Sampling.** Start with 24 newly written tasks: six each in algebra, affine functions, coordinate geometry and finite probability. In each domain target four true fixed specifications and two false claims requesting refutation. Use public cases for calibration only. Freeze the held-out prompts and answer keys before collection; group splits by problem family, not by superficial parameter changes.
- **Candidate collection.** Two fixed model versions, one fresh attempt per task each (48 planned candidates). Record exact prompt, date, model/version, tool access, resources, seed if available, attempt policy, and raw output. Do not supply public solutions or run further attempts for only one model. Redact secrets and unrelated personal data before any public release. Record exclusions and all terminal statuses.
- **Gold labels.** Recruit two independent reviewers. Hide model identity and automatic decisions from reviewers; randomize order. Before adjudication, record each verdict, drift category, and the shortest distinguishing witness or ambiguity. An independent adjudicator resolves disagreements; unresolved cases stay separate. The planned study is not a report of reviewers already recruited.
- **Comparison.** Compare the two methods on the same candidates: (A) build-only, accepting valid compilation of the submitted answer; (B) build plus specification review. Judge false-target answers against the required formal refutation, never against proof of the false proposition. Specify the accepted compilation environment and dependency-audit settings before collection.
- **Reporting.** Show the paired decision table, counts and denominators. Report false acceptance among gold-rejected candidates and the share of build-passing candidates whose specifications drift; separately report false rejection among gold-accepted candidates, all unrun/ambiguous cases, and reviewer agreement before adjudication. Include uncertainty and counts by task type. The two candidates for a task are related; if bootstrapping paired differences, resample tasks (not individual answers). Treat the small, selected set as a pilot, not a general ranking.

## Related work and scope

- [miniF2F](https://arxiv.org/abs/2109.00110) provides a cross-system formal theorem proving benchmark. This project does not attempt to match its breadth or rank provers.
- [ProofNet](https://arxiv.org/abs/2302.12433) targets undergraduate formalization and proving. Its paired informal and formal artifacts motivate keeping an explicit reference for each task.
- [ProofNetVerif / ProofNet# / RLM25](https://aclanthology.org/2025.emnlp-main.907/) directly studies evaluating formal-statement equivalence. The smaller contribution proposed here is an educational error-and-repair corpus plus a transparent human review protocol with checkable witnesses, not a new general equivalence checker.

## What the owner can document as a contribution

The source records the portfolio owner's selection of three square-monotonicity checks: weaken a hypothesis, test zero as a boundary, and ask whether the real-order argument transfers to complex numbers. Keep that separate from AI-assisted proof drafting, verification performed by CI, and future independent review. Add any further owner-reviewed cases only after review, with the exact revision, what was checked, the observed counterexample, and a short explanation in the owner's words.
