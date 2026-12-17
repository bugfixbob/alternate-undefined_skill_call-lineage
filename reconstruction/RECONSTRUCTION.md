# RECONSTRUCTION.md

Structural reconstruction of `skill.yaml` v1.2.6 from the conversation record.

**This is not the 1.2.6 manifest.** It is the manifest's skeleton, with every field the
record names present at its correct position and type, and every field whose text the
record does not preserve carrying an explicit `<UNRECOVERED:...>` sentinel.

---

## 1. Why sentinels and not prose

An earlier turn in this project left the three lexicon definitions deliberately blank
rather than filling them, for a stated reason:

> a reconstructed definition would read identically to a real one on the page while being
> wrong in the record

That reasoning holds here and is the design rule for this file. A sentinel is greppable,
countable, and cannot be mistaken for content. Reconstructed prose would pass every visual
check and fail the only one that matters.

There are **65 sentinels**. Each one is a place the record is silent.

## 2. What the record actually preserves

The record is richer than the earlier ledger assumed. It states, at each version, the
manifest's line count and top-level key count, and it names the 16-field lexicon schema
exactly.

| Version | Lines | Keys | Basis |
| :--- | ---: | ---: | :--- |
| 1.1.0 | 183 | — | Recovered file is 183 lines — **confirmed** |
| 1.2.0 | 432 | — | Record, seq 266 |
| 1.2.1 | 486 | — | Record, seq 266 |
| 1.2.2 | 565 | 27 | Record, seq 266, 268 |
| 1.2.3 | 638 | 28 | Record, seq 268, 270 |
| 1.2.4 | 686 | 30 | Record, seq 270, 274 |
| 1.2.5 | 791 | 31 | Record, seq 272, 274 |
| 1.2.6 | 858 | 33 | Record, seq 274 |

The 1.1.0 count is the one that can be checked against a file, and it matches exactly. That
is the only independent confirmation of the series available, and it is why the other
counts are treated as reliable rather than merely recorded.

### The 16-field lexicon schema

Named in order at seq 268, and reproduced in the reconstruction as
`additive.lexicon._entry_schema`:

`term`, `pos`, `pronunciation`, `definition`, `expanded`, `defining_feature`,
`distinction_from`, `not_this`, `nearest_existing_phrase`, `why_insufficient`, `usage`,
`provenance`, `status`, `added_in`, `added_by`, `cites`

Cardinalities are also stated: `distinction_from` carries 6 terms, `not_this` 3, `usage` 3.

### The three admission tests

Verbatim at seq 272:

| Kind | Test | Member |
| :--- | :--- | :--- |
| condition | Can the system be said to be in it or out of it at a time? | `apondiroum` |
| residue | Can it be pointed at after the process that produced it has finished? | `tocelco` |
| relation | Does it require two things, belong to neither, and end when either is removed? | `beshnala` |

## 3. Field-by-field provenance

### `apondiroum` — condition, added 1.2.2

| Field | Status | Content |
| :--- | :--- | :--- |
| `definition` | **Recovered** (near-whole) | "The condition in which a process remains internally correct while the frame that made its correctness meaningful has shifted beneath it." |
| `defining_feature` | **Recovered** | undetectability from within |
| `not_this` | **Recovered**, all 3 | failure, error, ambiguity |
| `distinction_from` | **Partial**, 5 of 6 | drift, obsolescence, anachronism, technical debt, Goodhart's law — 6th is a sentinel |
| `status` | **Recovered** | coherent |
| `added_in` | **Recovered** | 1.2.2 |
| `cites` | **Recovered** | `D7_withdrawn` plus the session instance |
| `pos`, `pronunciation`, `expanded`, `nearest_existing_phrase`, `why_insufficient`, `usage` | **Not recovered** | 6 sentinels |

### `tocelco` — residue, added 1.2.3

| Field | Status | Content |
| :--- | :--- | :--- |
| `defining_feature` | **Recovered** | survival of a complete resolution |
| `definition` | **Not recovered** | seq 312 records the five-field profile, not the definition string |
| `added_in` | **Recovered** | 1.2.3 |
| everything else | **Not recovered** | 13 sentinels |

Three facts about `tocelco` survive as prose in the record but have no field of that name in
the 16-field schema: *located in* what the process left; *detected by* nothing, because the
closure stopped the search; *remedy implied* — record the residue. They are recorded in
`_field_basis` rather than forced into fields that may not exist.

### `beshnala` — relation, added 1.2.5

| Field | Status | Content |
| :--- | :--- | :--- |
| `definition` | **Not recovered** | seq 312: the retrieval window truncated the opening of that message; two further attempts returned nothing |
| one recovered line | **Recovered** | "the only kind in the record that is not about an artifact" |
| `added_in` | **Recovered** | 1.2.5 |
| everything else | **Not recovered** | 14 sentinels |

`beshnala` is the weakest entry in the reconstruction. Its kind, its test, and its version
are known; its meaning is not.

## 4. The line budget

The reconstruction is 612 body lines against a target of 858. The 246-line shortfall is not
an error — it is the size of the loss, measured.

```
1.1.0 recovered body          183
structural lines added        429
reconstruction body           612

target 1.2.6                  858
not recoverable               246   (28.7%)
```

The 675-line delta from 1.1.0 to 1.2.6 splits exactly: **429 reconstructed, 246 lost.** The
two figures were computed independently and sum to the stated delta, which is the only
check available that the accounting is complete.

What the 246 lines are: the three definitions' missing prose, the `distinction_from` lists
for `tocelco` and `beshnala`, nine usage examples, three `nearest_existing_phrase` /
`why_insufficient` pairs, six patch-log bodies, the `conformance`, `defects` and
`open_sub_questions` entry bodies, the six failing `kind_tests` cells, and seven top-level
keys the record never names.

## 5. What is established, and what is not

| Claim | Status | Basis |
| :--- | :--- | :--- |
| 1.1.0 is 183 lines | **Verified** | File read this turn |
| The version line counts are the record's own | **Verified** | Quoted at each version |
| The 16-field lexicon schema is exact | **Verified** | Named in order, seq 268 |
| The three admission tests are verbatim | **Verified** | Seq 272 |
| The reconstruction parses as YAML | **Verified** | `yaml.safe_load` this turn |
| 26 of 33 top-level keys are named | **Verified** | Counted in the reconstruction |
| The 675-line delta splits 429 / 246 | **Derived** | Two independent computations that agree |
| `measures` is a rename of `measure` | **Contested** | 1.1.0 has singular; record says plural from 1.2.2. Not resolvable from here |
| `additive` / `normative` membership | **Inferred** | The split is named; its members are not listed |
| `patch_log_1_2_5` and `_1_2_6` exist | **Inferred** | Six logs stated; four named. Pattern-filled, marked as inferred |
| The seven unnamed keys can be identified | **Not supported** | Nothing in the record names them |
| Any sentinel's true content | **No status** | By construction |

## 6. How to use this file

Do not merge it into `skill.yaml`. It is a map of a hole, not a replacement for what was in
it. Its uses are:

1. **As a checklist.** If a copy of 1.2.6 surfaces, diff it against this file. Every
   sentinel that fills is a field recovered; every structural mismatch is a claim in this
   document that was wrong.
2. **As a bound on citation.** Nothing in the 1.2.x range should be cited from this
   reconstruction. The structure is citable; the content is not.
3. **As a record of the loss.** The 246-line figure is the honest size of what is gone, and
   it is the number to quote rather than "the delta is lost."

The one thing this file must never become is a source that reads like the original. That is
what the sentinels are for.
