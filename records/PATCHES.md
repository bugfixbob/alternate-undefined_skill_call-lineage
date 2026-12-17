# PATCHES.md

Two defects recorded in `RECOVERY.md` were fixed on 2026-12-16. The baseline in
`artifacts/` is **unmodified** — every file there still hashes to the value in
`RECOVERY.md` §3. The fixes live in `patched/artifacts/` so the recovered set stays
byte-identical and independently verifiable.

Neither patch has been checked by its own toolchain. No TLC, Quint, Dafny, Agda, Lean,
Coq or `rustc` was available. Both are source-level corrections with the reasoning stated
inline; confirmation is outstanding.

---

## Patch 1 — F13, `DualThreadReading.tla`

**File:** `patched/artifacts/DualThreadReading.tla` (4,287 → 4,967 bytes)
**Baseline:** `artifacts/DualThreadReading.tla`

### Defect

`Check` was the only action in the module with no `UNCHANGED` clause:

```tla
Check ==
    /\ phase = "check"
    /\ phase' \in {"read", "overflow"}
```

In TLA+ an unmentioned primed variable is unconstrained. `Check` therefore admitted a
transition assigning arbitrary next values to `dag`, `pending`, `located`, `timeFrame`,
`retentionCap`, `governor` and `rootHash`.

`Acyclic`, `AuthorityNotInStore` and `SinkInvariant` are all stated as invariants of
`Spec`. None is preserved by that transition, so **none of the three was inductive**. The
module established nothing about safety.

### Fix

```tla
Check ==
    /\ phase = "check"
    /\ phase' \in {"read", "overflow"}
    /\ UNCHANGED <<dag, pending, located, timeFrame, retentionCap, governor, rootHash>>
```

One clause. No other line changed.

### Verification performed

All seven actions were re-parsed after the patch. Every one now either constrains or
declares `UNCHANGED` for all seven non-phase variables:

| Action | Missing variables after patch |
| :--- | :--- |
| `Segment` | none |
| `Read` | none |
| `Differential` | none |
| `Link` | none |
| `Check` | none |
| `Overflow` | none |
| `Terminate` | none |

**Not verified:** that TLC now proves the three invariants. The patch removes the known
counterexample path; it does not establish that no other path exists.

---

## Patch 2 — F12, `dual_thread_reading.qnt`

**File:** `patched/artifacts/dual_thread_reading.qnt` (1,974 → 4,314 bytes)
**Baseline:** `artifacts/dual_thread_reading.qnt`

### Defect

The model declared seven phases and wired two transitions:

```quint
action segment      = all { phase == Segment, phase' = Read, ... }
action differential = { nondet s = pending.oneOf() all { phase == Read, phase' = Link, ... } }
```

No action was guarded on `Link` or `Check`. Reachability from `init`:

```
reachable   : Segment, Read, Link
unreachable : Differential, Check, Overflow, Done
deadlock    : Link
dead actions: overflow, terminate
```

`storeBound` and `sinkInvariant` were therefore evaluated over two transitions. Any
conclusion drawn from this model about overflow, termination or store governance was drawn
from a model that could not reach the states in question.

Note also that `differential` jumped `Read → Link`, skipping the `Differential` phase it
declared.

### Fix

Three actions added and one guard changed:

| Change | Detail |
| :--- | :--- |
| added `read` | `Read → Differential` |
| changed `differential` guard | `phase == Read` → `phase == Differential` |
| added `link` | `Link → Check` |
| added `check` | `Check → Read` (the back edge) |
| extended `step` | `any { segment, read, differential, link, check, overflow, terminate }` |

No variable, type or temporal property was altered.

### Verification performed

Reachability recomputed from the patched guards:

```
reachable   : Segment, Read, Differential, Link, Check, Overflow, Done
unreachable : none
dead actions: none
```

`Overflow` and `Done` have no outgoing actions, which is correct — they are terminal
phases, not deadlocks. The phase graph now matches `DualThreadReading.tla`:

```
Segment → Read → Differential → Link → Check → {Read, Overflow, Done}
```

**Not verified:** that the Quint checker accepts the file or that `storeBound` holds. The
reachability result is computed from the guards as written, not from a checker run.

---

## Not patched

These were left alone deliberately. Each is a design question, not a defect, and patching
them would mean choosing a position the archive does not take.

| Finding | Why left open |
| :--- | :--- |
| F4 — capacity direction | Python doubles only; Dafny, Quint and TLA+ are bidirectional. The manifest says `bidirectional`. Three of four disagree with it, so the manifest may be the thing that is wrong. |
| F5 — `drain` never calls `overflow` | Wiring them changes the reference implementation's behaviour. That is a design decision. |
| F6 — Python leaves `governor` untouched within retention | A third position on X6. Recorded, not resolved. |
| F8 — `debug_assert!` acyclicity | Changing it to a hard error changes the release contract. |
| F9 — 128-bit vs 64-bit hashes | Reconciling them means picking a hash function for both. |
| F10 — polarity-blind differential | The function may be intended this way. Recorded as a finding, not corrected. |
| F15 — unwired `Authority` | Requires deciding whether `Store::insert` should take a token. |
| F16 — unprovable Dafny lemma | The file already says it is unprovable as stated. Strengthening the precondition is a modelling choice. |
