# Review: claim-reading-under-frame (`/customrootundefined`)

Date: 2026-12-17. The review itself changed nothing. It led to V2.0, which is now V2.2 under `skill-v2.2/` in bugfixbob/alternate-undefined_skill_call-lineage. This is the review as written then, with two marked corrections.

## What was reviewed, and why that version

- **Live**: bugfixbob/undefined_skill_call at commit 27f1be8, `SKILL.md` + `skill.yaml` 1.1.0. This is the only version that exists outside the lineage bundle.
- **Head of the 1.2.x line**: `versions/skill.v1.2.7-candidate.yaml` (57,583 bytes, 1,570 lines, 38 keys). The bundle README calls it "the current head of the line".
- **2.0.0**: `versions/skill.v2.0.0.yaml` (dated 2026-12-15, "Supersedes: 1.1.0"), drafted in the shared ChatLLM thread.
- **Usage**: the shared ChatLLM conversation, where the skill is called as `/customrootundefined`.

All three were reviewed, because the first finding is that they are three different skills.

## Findings, most important first

### 1. One skill, three live definitions that contradict each other
1.2.7-candidate and 2.0.0 both descend from 1.1.0 and were never reconciled. Neither file mentions the other. They resolve the same conflicts in opposite ways:

| Item | 1.2.7-candidate | 2.0.0 |
|---|---|---|
| X11, the colon | `:` ends a node and emits a relation edge. `"a: b"` gives 2 nodes. | `:` creates no node. `"a: b"` gives 1 node. |
| X12 | a fourth differential outcome, `asymmetric` | not in the 2.0.0 file; in the shared thread, a defect registered after 2.0.0's first run |
| `advance` predicate | "does this change a status already assigned" | "does this change the answer to the objective" |
| request gate | none | `invoke_when_not` for requests and normative input |

C2, C4, C5 and C6 also mean different things in the two heads (for example C4 is frame capture in 1.2.x and the unused structural outcome in 2.0.0), and 2.0.0 adds a C7. *(Corrected in V2.1: this first said "C2 to C6"; C3 means the same in both.)* *(Corrected in the alignment commit: the first version of this review said 2.0.0's X12 was in the file.)*

The same input therefore gets a different node count, a different stop point and a different status depending on which file an agent loads. The repo and its `SKILL.md`, which is what a platform would load, are still 1.1.0. Under your Frame Drift instruction this is the "several definitions of one thing" failure, and it is the cause of most of the defects below.

### 2. The skill is almost always invoked on requests, and 1.1.0 and 1.2.7 have no gate for that
Of the 16 messages in the shared thread that call `/customrootundefined` (that I could read), all 16 were requests: "make an outline for a Gradle system build", "make it into a react playground", "It won't open… find error… implement fix", "Create a definition and summary for a new word", "Explain tokenization…". A request has no truth value, so the status ladder has nothing to grade. 2.0.0 found this ("Six of six inputs… were requests") and added `invoke_when_not`, but it never reached `SKILL.md`, and the 1.2.x line has nothing equivalent.

### 3. 2.0.0's stop rule cannot fire in the environment it runs in
2.0.0 says "Terminate when all three predicates are empty" and also says an unreadable corpus makes discovery `no_status`, "not empty". The source thread ran with no internet the whole time (`external_anchor` is marked "unexercised"), so discovery was always `no_status`, and the rule as written never terminates. 1.1.0's rule had the opposite fault, C1: it read "not repeated" as "novel".

### 4. The reference code breaks the skill's core rule, and the tests are too loose to notice
The rule says marks are "boundary events inside a segment, never extra nodes". `artifacts/reference.py` `segment()` splits on every mark. I ran it:

| Input | reference.py | Rule says |
|---|---|---|
| `Wait?!` | `['Wait?', '!']` | 1 node |
| `Hello...` | `['Hello.', '.', '.']` | 1 node |
| `3.14 is pi.` | `['3.', '14 is pi.']` | 1 node *(withdrawn in V2.2: the owner kept 2 nodes, as in the D7 withdrawal)* |

`tests/test_reference.py` only checks `nodes <= 1 + marks`, which these outputs satisfy, so the bug passes. 1.2.7 also lists A9 (reference.py) as `conforming, resolved_in: 1.2.1`, with `segment_with_relations()` and `Outcome.ASYMMETRIC`. Neither exists in the repo's reference.py. The manifest describes code that was never committed.

### 5. The Coq artifact still asserts a false theorem
`artifacts/Linearity.v` proves `node_count ss <= 1 + total_marks ss` for any list of segments. Two segments with no marks give `2 <= 1`. 1.2.x recorded this as D1 with two fixes and left it at `pending_construction`; the repo still has the original. I could not run `coqc` here, so this rests on the counterexample, not on a checker. The fix is a choice about what the bound means, so it is yours (see Decisions).

### 6. The manifest is mostly records, loaded as if it were procedure
Of 1.2.7's 1,570 lines, about 300 describe what the reader does (threads, boundaries, statuses, rationals, termination, the four 1.1.1 blocks). The rest is lineage: seven patch logs, conflict and defect registers, resolution logs, conformance tables, and a 230-line lexicon of three coined words. An agent that loads this reads history as live instructions. It also creates the bookkeeping drift the file then spends lines repairing (D9: `resolution_state` counts copied unchanged from 1.2.0 to 1.2.6).

### 7. No output contract
No version says what the caller gets back or how long it should be. The thread's responses ran to full documents for one-line asks. V2.0 adds a five-part contract and puts the reading after the requested work.

### 8. Four names for one thing
`claim-reading-under-frame` (manifest), `/customrootundefined` (how you call it), `undefined_skill_call` (repo), `undefined_custom--root_lineage_skill` (the repo you created on 2026-12-17 at 10:06 UTC, which holds only a README). Not a defect in the logic, but it is how the two heads came to grow in different places.

## Smaller items
- R5 (declare the comparison set) exists only in 2.0.0.
- `answer_adequacy.answers_adjacent` has no definition in any version.
- `authority.rs` acyclicity is `debug_assert!` only (D2). Its 3 tests pass in a debug build; the check disappears in release.
- `boundaries.governance.detector` is still null in 1.1.0 and 2.0.0; 1.2.7 proposes one and marks it unverified.

## Decisions (made by the owner on 2026-12-17: the three suggestions below, version named V2.0)
1. **D-colon.** One node with an internal relation (2.0.0, what I'd suggest, because 1.2.7's own `residual` admits its split leaves fragments that are not claims), or split plus edge (1.2.1).
2. **D-stop.** Stop on repetition or no advance, and report discovery separately (what I'd suggest), or keep 2.0.0's three-predicate rule and add an exception for an unreadable corpus.
3. **Coq bound (D1).** Fix A from CONFLICTS_SOLVE (every segment has at least one mark, bound `<= total_marks`) rejects the unmarked last node that `"no marks"` produces. Fix B (`<= total_marks + count_empty`) is always true but says little. A third option matches `patches/segment.py`: only the last segment may be unmarked, bound `<= 1 + total_marks`. I'd suggest the third, since it states what the code does, but the bound is your call.
4. **Version number and name** for the merged skill.

## Proposed next phase (Structure Map, waiting on your yes)
Objective: one definition of the skill, in one repository, with artifacts that match it.
1. You pick D-colon, D-stop and the Coq bound. (Done 2026-12-17.)
2. Fold your picks into `SKILL.md` V2.0. (Done 2026-12-17.)
3. Move the 1.2.x and 2.0.0 records into one `records/` tree with one conflict numbering (X12 needs two IDs).
4. Replace `segment()` in reference.py with `patches/segment.py`; tighten `test_reference.py` so the bare-mark bug fails.
5. Fix `Linearity.v` to the chosen bound; mark artifacts honestly where no checker ran.
6. Push to GitHub once you say yes, to whichever repository you choose.

## Not checked
- The shared thread hides many steps ("15 steps hidden", "153 steps hidden"), so some reasoning behind 2.0.0 and the 1.2.x line is not visible.
- What is installed on the ChatLLM Skills page today. I could only see that `/customrootundefined` was invoked.
- `tests/test_reference.py` (needs hypothesis, not installed), and every formal artifact (no toolchain).
- V2.0 has not been run on any real input.
