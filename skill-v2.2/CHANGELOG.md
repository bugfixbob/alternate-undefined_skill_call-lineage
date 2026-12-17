# Changelog: claim-reading-under-frame

## V2.2 (2026-12-17)

One rule change, the formal models fixed and checked, and one script fix.

- **Digit rule removed (owner's choice, 2026-12-17).** V2.0 and V2.1 said a mark between two digits is not a boundary. That rule came from the V2.0 review, not from either older head, and it reversed the owner's own correction in the shared ChatLLM thread: the model called splitting `3.14` a defect (D7), the owner answered "No it worked as intended", and D7 was withdrawn, with grouping `3.14` or `V1.2` left to the governance layer. V2.2 goes back to that: `3.14` is two nodes. `patches/segment.py` and its checks changed to match; the node bound and Linearity.v are unaffected.
- **Linearity.v checked.** `coqc` 8.18.0 compiles it with no axioms (D1).
- **TLA+ model fixed** (`../artifacts/DualThreadReading.tla`). TLC found: `Terminates` was not a formula (`phase ~> "done"`); Link let a node list itself as its parent, breaking Acyclic; Check could enter "overflow", which can never fire, or re-enter "read" with nothing pending, and deadlock there. Fixes: Link takes parents only from the DAG and never itself; each Check exit is guarded; Terminates is stated as drain termination. `../artifacts/MC.tla` and `MC.cfg` are a finite model, since `Node` ranges over STRING.
- **Quint model fixed** (`../artifacts/dual_thread_reading.qnt`). `check` is guarded on pending being non-empty, which removes the deadlock at Differential. `Asymmetric` added to `Outcome` to match Step 3; no variable uses `Outcome`, so this changes no behaviour. `../artifacts/dual_thread_reading_check.qnt` is the instance used to simulate it.
- **`push.sh`.** It checked for the repo with `gh repo view`, and any failure (not signed in, offline, no GraphQL) sent it to create a repo that exists, which stops the script before the push. It now asks the REST API and creates only on HTTP 404. The README's by-hand push now points at this fork, not undefined_skill_call.
- **Renamed** `skill-v2.1/` to `skill-v2.2/` and `records/V2.1_DISPOSITIONS.md` to `records/V2.2_DISPOSITIONS.md`. V2.1 stays readable at commit bfc88be.

Still open: in both models nothing advances `timeFrame` or gives authority to the store, so Overflow, `AuthorityNotInStore` and `storeBound` hold without testing anything. Fixing that needs a design choice.

## V2.1 (2026-12-17)

Same rules as V2.0. The reading procedure in `SKILL.md` is unchanged apart from its version line. V2.1 corrects the records around it and one script.

- **Renamed** `skill-v2.0/` to `skill-v2.1/` and `records/V2.0_DISPOSITIONS.md` to `records/V2.1_DISPOSITIONS.md`. V2.0 stays readable at commit 7ba370e.
- **ID clashes rechecked** against the three manifests and the shared thread. C3 does not clash (the V2.0 report said "C2 to C6"; the clashes are C2, C4, C5, C6, plus 2.0.0's C7). X9 probably does not clash (inferred). X10 does, and is added as X10-2.0.0. X12-2.0.0 is now described as the node-count defect it was. Details at the end of `../records/V2.1_DISPOSITIONS.md`.
- **`push.sh` fallback fixed.** V2.0's change made a missing repo get created as private, which matches the fork (private, checked 2026-12-17). That part stands. The fallback itself could never finish: the script adds the `origin` remote first, then called `gh repo create --source=. --remote=origin`, which tries to add `origin` again and fails, so the push never ran. It now calls `gh repo create "$REPO" --private` alone. This bug was in the original script too. Checked with a stub `gh` in a scratch folder, not against GitHub.

## V2.0 (2026-12-17)


Date: 2026-12-17. Status: draft_unverified (never run on a real input).
Bases read: `skill.yaml` and `SKILL.md` in bugfixbob/undefined_skill_call (1.1.0, what is live), `versions/skill.v1.2.7-candidate.yaml` and `versions/skill.v2.0.0.yaml` from the lineage bundle.

**This V2.0 is not `versions/skill.v2.0.0.yaml`.** That file is an older 2.0.0 draft from 2026-12-15, kept unchanged. V2.0 merges it with the 1.2.7 candidate; both descend from 1.1.0 and were never reconciled. The owner chose the name V2.0 on 2026-12-17. Anyone citing "2.0" should say which one: `skill-v2.0/SKILL.md` (this) or `versions/skill.v2.0.0.yaml` (the older draft).

## Structure
- One file, `SKILL.md` (about 130 lines), is now the single definition. 1.2.7-candidate is 1,570 lines, of which roughly 300 are procedure; the rest is records.
- Left out of the running skill (they stay, unchanged, in `versions/` and `records/`): resolution_state, conflicts, design_conflicts, defects, findings, open_sub_questions, resolution_log, all seven patch logs, conformance, artifacts, lexicon_kinds, lexicon (apondiroum, tocelco, beshnala), authority_model, measures, retention, acyclicity, edge_bound, principle, migration.
- The YAML manifest is no longer a second copy of the procedure. Proposed: generate it from SKILL.md, or keep it for records only.

## Added
- **Step 0, the input gate.** Requests and instructions are done normally, and only the claims inside them are read. Normative input gets coherent/incoherent only. Source: 2.0.0 `invoke_when_not` and the `request` / `normative` statuses (P4, P5), which never reached SKILL.md.
- **Step 1, declare objective and comparison set** in the output. Source: 2.0.0 R5 and C1. 1.2.7 fixed the comparison set as `session_dag` but never required it to be stated.
- **Output contract**: five parts, short, reading as appendix when the caller asked for something else. New; neither head had one.
- **Fourth differential outcome `asymmetric`** (A silent, B found a tension). Source: 1.2.0 X12. 2.0.0 lacks it, so its table is not exhaustive.
- **Adequacy as a second axis next to status.** Source: 1.2.7 `answer_adequacy`. The undefined value `answers_adjacent` is dropped.
- **Reading instruments**: sense fork, deleted agent, imported tense, reading economy. Source: 1.2.7 `sense_discipline`, `deleted_agent`, `reading_economy` (ported from 1.1.1), plus the tense check from 1.0.
- **Checks**: generator-needs-a-test and degenerate-distribution. Source: 2.0.0 `checks` (P7, P8).

## Changed
- **Segmentation.** A run of marks is one boundary; marks between digits are not boundaries *(removed in V2.2)*; only the last node may be unmarked. This matches the 1.1.0 rule ("marks are never extra nodes"), which the reference code breaks. See `patches/segment.py`.
- **Colon (owner's choice, 2026-12-17).** No node; a relation inside its node, as in the older 2.0.0. The 1.2.1 rule (split plus edge) is withdrawn. Both had used conflict ID X11.
- **Termination (owner's choice, 2026-12-17).** Stop on repetition or on no advance; report discovery as empty or no_status. 2.0.0's "all three predicates empty" can never fire when the corpus is unreadable, which was every run in the source thread.
- **Coq bound (owner's choice, 2026-12-17).** Only the last segment may have no marks; nodes <= 1 + total marks. `patches/Linearity.v` states and proves it, but it has not been run through coqc. The colon is also removed from the Coq `Mark` type.
- **Citability** split into "as evidence" and "as frame" (from 1.2.x F1). `coherent` is citable as frame only.

## Dropped from the running skill
- `authority`, `retention`, `measure(s)`: they describe the artifacts' state machine, not what the reader does. Kept in `../versions/`. One consequence: 1.1.0's `may_not: persist_beyond_session` no longer appears, so the degenerate-distribution check now says the caller keeps the tally.
- `novel_partial` status (2.0.0): folded into the stop rule; "not repeated" is never "novel".
- `answers_adjacent`: never defined in any version.

## Not changed
- Premise and rule.
- Name `claim-reading-under-frame`.

## Correction (alignment commit, 2026-12-17)
The first version of this changelog listed "the ten statuses, R1 to R4" as unchanged. That was wrong:
- R1 now covers load-bearing nodes, not every segment.
- R2 now also requires saying what was not verified (2.0.0's R2), not only where each answer stops holding.
- Five status tests use the 2.0.0 draft's wording: contradicted, incoherent, derived, located, no_status.
- R5 (name the comparison set) is new to this line.

## Version names
- **V2.2**: this file set, 2026-12-17. V2.1 without the digit rule.
- **V2.1**: commit bfc88be. Same rules as V2.0.
- **V2.0**: named by the owner on 2026-12-17; at commit 7ba370e.
- **2.0.0 draft (Dec 15)**: `../versions/skill.v2.0.0.yaml`, older and different, kept unchanged.
- **ChatLLM labels** `/customrootundefined - V1.2`, `- V1.4`, `- V1.6`: used when calling the skill; they map to no manifest version. V2.0 follows them as the next label.

## Not verified
- No run of V2.0 against a real input.
- `patches/segment.py` passes its own 10 cases and 5 properties over 20,000 random inputs (`python3 -I check_segment.py`). It has not replaced `artifacts/reference.py` in undefined_skill_call, and `tests/test_reference.py` was not run (hypothesis is not installed here).
- No formal artifact was machine-checked, `patches/Linearity.v` included. No Coq, Lean, Agda, Dafny, TLA+ or Quint toolchain here. *(V2.2: Coq, TLA+ and Quint now checked; Lean, Agda and Dafny are not in this repository.)*
- `MANIFEST.sha256` at the repo root was not changed in cf829d5. (Regenerated in 7ba370e, in V2.1 and in V2.2.)
