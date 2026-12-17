# alternate-undefined_skill_call-lineage

Lineage, reconciliation records and figures for the `claim-reading-under-frame`
skill (called `/customrootundefined` on ChatLLM), and its current definition, V2.2.

This repository is a full copy of `bugfixbob/undefined_skill_call-lineage`, with
its history, plus `skill-v2.2/`. It is a **record**, not a package. Nothing here
is installed by cloning it. The skill is applied through the Skills page of the
platform, or by an agent that can write to it.

**Current definition: `skill-v2.2/SKILL.md` (V2.2, 2026-12-17).** Every other
manifest in this repository describes an earlier version and is kept for history.
What V2.2 does with each recorded conflict and defect is in
`records/V2.2_DISPOSITIONS.md`.


## Layout

```
skill-v2.2/                    V2.2: SKILL.md (current), review, changelog, patches
skill.yaml                     1.1.0 baseline, kept for history (not current)
versions/                      one file per manifest version, oldest first
reconstruction/                the sentinel reconstruction of 1.2.6 and its method
records/                       reconciliation, port record, patches, conflicts,
                               V2.2 dispositions
figures/                       five SVG figures
artifacts/                     Quint and TLA+ specifications (F12, F13, V2.2 fixes)
                               and MC.tla/MC.cfg, the finite model TLC runs
```


## Versions

Three numberings have been used for this skill. They are kept apart here:
- manifest versions in `versions/` (1.1.0 to 1.2.7-candidate, and the
  **2.0.0 draft (Dec 15)**, which is not V2.0, V2.1 or V2.2);
- **V2.2**, the merged definition in `skill-v2.2/`. The owner named it V2.0 on
  2026-12-17; V2.1 (commit bfc88be) kept the same rules and corrected the
  records; V2.2 drops V2.1's digit exception and fixes the formal models. V2.0 is
  at commit 7ba370e;
- the labels used when calling the skill on ChatLLM (`- V1.2`, `- V1.4`,
  `- V1.6`), which map to no manifest version.


| file | bytes | chars | lines | keys | version |
|---|---:|---:|---:|---:|---|
| `versions/skill.v1.1.0.yaml` | 9,577 | 9,567 | 183 | 14 | 1.1.0 |
| `versions/skill.v1.1.1.yaml` | 20,082 | 20,072 | 380 | 23 | 1.1.1 |
| `versions/skill.v1.2.0.yaml` | 24,067 | 24,035 | 432 | 24 | 1.2.0 |
| `versions/skill.v1.2.1.yaml` | 27,499 | 27,465 | 486 | 25 | 1.2.1 |
| `versions/skill.v1.2.2.yaml` | 31,845 | 31,798 | 565 | 27 | 1.2.2 |
| `versions/skill.v1.2.3.yaml` | 35,579 | 35,523 | 638 | 28 | 1.2.3 |
| `versions/skill.v1.2.4.yaml` | 37,471 | 37,415 | 686 | 30 | 1.2.4 |
| `versions/skill.v1.2.5.yaml` | 43,593 | 43,527 | 791 | 31 | 1.2.5 |
| `versions/skill.v1.2.6-candidate.yaml` | 43,331 | 43,283 | 1,281 | 33 | 1.2.6-candidate |
| `versions/skill.v1.2.7-candidate.yaml` | 57,583 | 57,535 | 1,570 | 38 | 1.2.7-candidate |
| `versions/skill.v2.0.0.yaml` | 17,972 | 17,956 | 407 | 13 | 2.0.0 draft (Dec 15) |
| `skill-v2.2/SKILL.md` | see file | | | n/a | **V2.2 (current)** |

One correction to this table. Earlier revisions reported a single size column headed
"bytes" whose values were character counts, not byte counts - every one of the ten
reproduced `len(text)` exactly and was short of `len(bytes)` by the multi-byte UTF-8
overhead. Both figures are now given. The difference is not cosmetic: 1.2.7 is 57,583
bytes but 57,535 characters, and a size check written against the wrong one fails.

Two notes on that table, because the numbers invite a wrong reading.

`skill.v1.2.6-candidate.yaml` is 43,331 bytes across 1,281 lines, against 1.2.5's
43,593 bytes across 791. It is not larger in content - it is the same content
re-serialized by a YAML dumper, which reflows long strings and expands nested
maps. Line count is not comparable across the two files. Byte count is barely
comparable either. Key count is the honest measure: 31 -> 33.

`skill.v1.1.1.yaml` sits between 1.1.0 and 1.2.0 in the directory but not in the
lineage. It is a branch, not a step. See `records/RECONCILIATION_1.2.5_to_1.2.6.txt`
section 1 and section 7.


## The state of the lineage

V2.2 merges the two heads that grew from 1.1.0 and were never reconciled: the
1.2.x line (head: 1.2.7-candidate) and the 2.0.0 draft (Dec 15). The rest of this
section describes the 1.2.x line as it stood before V2.0.

The 1.2.x line is intact from 1.2.0 through 1.2.5. The 1.2.6 manifest was never
available; what exists is a reconstruction carrying sentinels where the record
did not preserve text.

Reconciling that reconstruction against 1.2.5 closed 55 of its 63 content
sentinels. Seven are open because they are new at 1.2.6 and 1.2.5 predates them.
One is a genuine gap. The reconstruction also omitted nine keys that were present
and populated in 1.2.5, and reported them as unrecoverable.

`versions/skill.v1.2.6-candidate.yaml` is 1.2.5 plus the two keys the record says
1.2.6 added - `kind_tests` and `patch_log_1_2_6` - which brings it to the 33-key
target exactly. It is a candidate, not a recovery. Its `build_provenance` block
says so in the file itself.

Six sentinels remain, all in `kind_tests.matrix`: the six failing cells of the
3x3 kind-test matrix. Those are the actual content 1.2.6 was written to add, and
they are not recoverable from the record.


`versions/skill.v1.2.7-candidate.yaml` is the head of the 1.2.x line: 1.2.6 plus
the four unique blocks of the 1.1.1 branch, ported rather than copied. None of the
four was taken verbatim. `sense_discipline` gained a `repairs` pointer to
`boundaries.governance`, which already records that its detector over-fires on
deliberate ambiguity; `answer_adequacy` had its flat list of ten statuses replaced
with a reference to `statuses`, because restating a governed enumeration in a
second place is the defect `lexicon_kinds` exists to prevent; `reading_economy`
gained a disambiguation against `measures.reading`, a different object under the
same word; `deleted_agent` gained a note that it is a detector, not a failure mode.
Three integration conflicts were adopted as X15, X16 and X17. The port is recorded
in `records/PORT_1.2.6_to_1.2.7.txt`.

That port also exposed an accounting defect, D9. `resolution_state` declared the
same five numbers - adopted 10, pending 12, blocked 1, no action 2, total 25 - in
1.2.0 through 1.2.6, and was never recomputed. The total was right at 1.2.0 and
stopped tracking when D6 was added at 1.2.1 and D8 at 1.2.5; the breakdown was
wrong even at 1.2.0. 1.2.7 states the counting rule, derives the numbers at build
time, asserts `total == entry count`, and records the superseded values so the
drift stays visible. It reads 12/16/1/3/32 against 17 conflicts, 6 design
conflicts and 9 defects.

D7 is referenced once, in `lexicon.beshnala.usage`, and defined nowhere in 1.2.5
or 1.2.6. 1.2.7 adds a tombstone recording that it was withdrawn and why, quoting
the one surviving line and marking the defect and artifact `unrecorded`. The
reference closes. What D7 asserted stays lost, because nothing in the manifest
says what it was.


## What is not verified

The F12 and F13 patches in `artifacts/` are source-level fixes. No checker has
run against them. `toolchain_confirmed` is false on both, and that has not
changed.

`fig1-recovery-state.svg` labels the 1.1.0 manifest "184-line yaml". The file is
183 lines by both newline count and splitlines. The figure is an archive artifact
and was left unedited; the discrepancy is recorded in `figures/FIGURES.md`.


## History

The two sections below were written for `bugfixbob/undefined_skill_call` before
this copy existed. They describe that repository and a read-only token, not this
one. `push.sh` has since been pointed at this repository; see Integrity below.

### The original repository, as of 2026-12-17

Verified against the GitHub API on 2026-12-17. `bugfixbob/undefined_skill_call`
exists: public, default branch `main`, created 2026-12-15T16:36:06Z, last pushed
2026-12-16T20:19:33Z, 36 KB, 22 blobs. It is **not** this bundle. It is the
v1.1.0 artifact repository that `SKILL.md` and its own README describe - root
`skill.yaml`, root `CONFLICTS.md`, nine formal artifacts under `artifacts/`,
`tests/test_reference.py`, and empty `src/` and `docs/`.

Only one file is byte-identical between the two: the repo's root `skill.yaml` and
`versions/skill.v1.1.0.yaml` share git blob `5dbd15d0`. Everything else differs
or is absent.

Four files exist on both sides with different content:

| path | repo | bundle | note |
|---|---:|---:|---|
| `.gitignore` | 401 | 45 | repo's is the fuller Python template |
| `README.md` | 1,304 | 6,724 | repo's describes the v1.1.0 artifact set |
| `artifacts/DualThreadReading.tla` | 4,287 | 4,967 | bundle's carries the F13 patch |
| `artifacts/dual_thread_reading.qnt` | 1,974 | 4,314 | bundle's carries the F12 patch |

The two artifact rows are the ones that matter. The repo holds the pre-patch
originals; the bundle holds the patched specifications. Pushing the bundle's
copies replaces the originals - a real change to files that currently pass no
checker either way, not a sync.

Seventeen repo files have no counterpart here: `.editorconfig`, `.env.example`,
`.gitattributes`, `.github/pull_request_template.md`, `CONFLICTS.md`, `SKILL.md`,
seven further artifacts (`Linearity.v`, `Overflow.dfy`, `Status.lean`,
`Termination.agda`, `authority.rs`, `dual_thread_reading.als`, `reference.py`),
three `.gitkeep` files, and `tests/test_reference.py`. They are not in this
bundle and must not be removed by a push.

Twenty-six bundle files are absent from the repo: the whole of `versions/`,
`records/`, `figures/` and `reconstruction/`, plus `MANIFEST.sha256` and
`push.sh`.

So the sync is **additive**. Push `versions/`, `records/`, `figures/`,
`reconstruction/`, `MANIFEST.sha256` and `push.sh`. Leave the root scaffold
alone. Treat the two `artifacts/` files as a separate decision.

Writing is still refused: `PUT` of a one-byte file to `records/.gitkeep`
returned 403 on 2026-12-17, and `POST /user/repos` returned 403 before that. The
connected token reads and does not write. The push at 20:19:33Z came from
something other than this token.


### Pushing (as written for the original repository)

The bundle was assembled locally because the connected GitHub token is read-only.
`push.sh` initialises, commits and pushes in one step:

```bash
bash push.sh
```

It expects `gh` to be authenticated, or an existing credential helper. To do it
by hand instead:

```bash
git init -b main
git add -A
git commit -m "skill manifest lineage, reconciliation records and figures"
git remote add origin https://github.com/bugfixbob/alternate-undefined_skill_call-lineage.git
git push -u origin main
```

The repository already exists. `push.sh` creates it only if GitHub answers 404;
any other failure to check skips the create and still pushes.
Writing contents needs a token with `repo` scope; the connected one has neither
that nor `public_repo`.


## Integrity

`MANIFEST.sha256` lists every tracked file except itself, `skill-v2.2/` included,
with its SHA-256. Verify with:

```bash
sha256sum -c MANIFEST.sha256
```

`push.sh` commits and pushes to `bugfixbob/alternate-undefined_skill_call-lineage`.
It no longer targets the original repository.
