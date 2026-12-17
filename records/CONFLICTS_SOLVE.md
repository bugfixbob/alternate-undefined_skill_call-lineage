# Conflicts — Resolutions

> Companion to `CONFLICTS.md`. That file records what the artifact set does not settle.
> This file proposes what would settle it, and states plainly what cannot be settled at all.

**Manifest:** 1.1.0 → proposed 1.2.0
**Entries addressed:** 25 (14 X, 6 C, 5 D)
**Resolvable:** 22 · **Blocked:** 1 · **No action:** 2
**Authority:** this file proposes. It does not decide. Every entry below is a proposal until it is recorded in `skill.yaml`.

---

## 0. How to read this file

### 0.1 Resolution classes

Four classes, **ranked by cost, never summed**. Each entry receives exactly one.

| Class | Name | What it costs | What it changes |
| :--- | :--- | :--- | :--- |
| **R1** | Reframe | Nothing. The conflict dissolves when the question is corrected. | Nothing |
| **R2** | Decide | A choice. One artifact is named normative. | `skill.yaml` only |
| **R3** | Construct | A specified change to an artifact. | Code, proof, or test |
| **R4** | Blocked | Not decidable with available evidence or toolchains. | Nothing. Recorded as a postulate |

The ranking matters. An R1 resolution is preferable to an R2 because it costs nothing and removes a question rather than answering it. An R3 is preferable to an R4 because it produces an artifact. A ledger that summed these would be counting work, not resolving conflicts.

### 0.2 What "resolved" means here

A resolution is **adopted** only when it appears in `skill.yaml`. Until then it is a proposal with a named cost. Six of the resolutions below are marked **proposed** rather than **derived** — they are constructions I can specify but cannot verify, and the distinction is recorded rather than smoothed.

### 0.3 Class distribution

| Class | Count | Entries |
| :--- | ---: | :--- |
| R1 Reframe | 6 | X2, X3, X9, X10, C4, C6 |
| R2 Decide | 4 | X1, X6, X13, X14 |
| R3 Construct | 12 | X4, X5, X11, X12, C1, C3, C5, D1, D2, D3, D4, D5 |
| R4 Blocked | 1 | C2 |
| No action | 2 | X7 (premised), X8 (closed) |

---

## 1. Four structural findings

Eleven of the twenty-two resolvable entries are not independent. They collapse into four findings. This is the substantive result of the exercise: the conflict ledger was longer than the conflict set.

### F1 — Role versus capability

**Collapses:** X5, X6, X14.

Three entries are one defect: a single boolean where two are needed.

- X5: `coherent` is load-bearing **and** non-citable. The artifact treats citability as one axis. It is two: *is this load-bearing* and *may this be cited as evidence*.
- X6: the store governs within retention (A7) **and** cannot hold authority (A8). The artifacts treat governance as one axis. It is two: *who is acting* (role) and *who is permitted* (capability).
- X14: A9 defaults `governor="caller"` and never sets `Store`, so it has silently adopted A8's side of X6 without recording the choice.

Both A7 and A8 already say this in comments. Neither manifest entry records it. The defect is not in the reasoning; it is in the schema.

### F2 — Measure scope

**Collapses:** X9, X10, C6.

Three entries are one question asked from three sides: *what is the measure measuring?*

The answer is that the rank is **process-relative**, not absolute.

| Process | Measure | Primary | Establishes |
| :--- | :--- | :--- | :--- |
| Drain | `(pending, located)` | `pending` | Termination |
| Re-reading | `(located, pending)` | `located` | **Non**-termination |

X9 asks when `located` governs. Answer: in the `p = 0` fiber — which is the re-reading regime, which is also where the measure stops establishing termination. That is not a defect. It is the measure correctly reporting its own limit.

X10 asks whether `pending` primary is justified. Answer: it is not an assumption, it is a scope declaration. It is correct for the drain and wrong for the reading.

C6 asks whether a located tension may be reopened. Answer: yes, when `pending` is empty — the same fiber.

One resolution closes three entries, and the singular "the measure" leaves the vocabulary.

### F3 — Proxy substitution

**Collapses:** X3, C1.

Two entries are one defect: a proxy used as a verdict.

| Proxy | Stands for | Valid as | Invalid as |
| :--- | :--- | :--- | :--- |
| Hash stability | No novel content | Signal | Verdict |
| Fairness liveness | The system acts | Signal | Verdict |
| Measure decrease | This step progresses | Signal | Verdict |

X3 lists three termination mechanisms that "can disagree." They cannot disagree, because they answer three different questions. The conflict exists only where one is used as a proxy for another — and that happens in exactly one place: the fast path, where hash stability is read as "no novel content." X3 therefore **reduces to C1**. It is a symptom, not an independent conflict.

### F4 — Reference versus contract

**Collapses:** X11, X13, D4.

Three entries are one defect: the executable specification is a **subset** of the contract it claims to reference, and the subset is undeclared.

| A9 behaviour | Contract says | Delta |
| :--- | :--- | :--- |
| Splits on `:` | `:` is a specification relation | Extra node |
| Doubles capacity only | Bidirectional (A7 `Adjust`) | No halving |
| Asserts `nodes <= marks + 1` | Exact law is `marks + 1 − [ends in mark]` | Bound too weak |

A reference implementation that is a subset of its contract is not a reference. It is a second, weaker specification that happens to share a name.

---

## 2. Resolutions — X

### X1 — Acyclicity: which mechanism is normative? · **R2**

**Resolution.** None. The question is malformed. Three mechanisms operate at three sites, and the **property** is normative, not the mechanism.

| Site | Mechanism | Artifact | Strength |
| :--- | :--- | :--- | :--- |
| Insertion | Precondition | A9 | Runtime rejection |
| Construction | Type / ownership | A8 | Compile-time |
| Model | Invariant | A1, A3 | Checked |

**Change.** `skill.yaml` gains `acyclicity: {normative: property, sites: {insertion: A9, construction: A8, model: [A1, A3]}}`.

**Cost.** The original framing is rejected rather than answered. **Partially blocked by D2** — the construction layer is `debug_assert!`-only, so the middle row is conditional on build profile.

### X2 — Dedup: four mechanisms · **R1**

**Resolution.** Two corrections.

First, the count is **three**, not four. `or_insert_with` (Rust) and `setdefault` (Python) are the same operation — insert-if-absent — in two languages.

Second, the claim "only Rust's is load-bearing for termination" is **not established**. A6's measure is over `ℕ`, not over the store; no dedup mechanism appears in it. Dedup is load-bearing for *store finiteness* and for *novelty detection*, which are different properties from drain termination.

**Change.** Correct the count; restate the property dedup serves.

**Cost.** The original claim is withdrawn, not resolved. That is the honest outcome.

### X3 — Termination: three mechanisms that disagree · **R1**

**Resolution.** They cannot disagree. They answer three questions: does the system act (temporal), does this step terminate (per-step), has content changed (novelty). The conflict exists only where one is used as a proxy for another.

**X3 reduces to C1.** See F3.

**Change.** Record the reduction in `CONFLICTS.md`; X3 becomes a pointer, not an entry.

**Cost.** The ledger loses an entry and gains a dependency.

### X4 — Explosion bound: nodes bounded, edges not · **R3**

**Resolution.** Derive the edge bound. `Store.insert` accepts an arbitrary parent set, so the worst case is a complete DAG:

$$|E| \le \frac{|V|(|V|-1)}{2}$$

Linear only if fan-out is restricted to one parent per node — which no artifact imposes.

**Change.** `skill.yaml` gains `edge_bound: quadratic`. A5 gains a note that its linear result is about nodes only and that the quadratic edge bound is the actual explosion risk.

**Cost.** The set now admits a quadratic bound where it previously admitted none. X4's "may not be linear" becomes "is not linear."

### X5 — Citability: `coherent` is load-bearing and non-citable · **R3**

**Resolution.** Split citability into two predicates.

| Status | `citable_as_evidence` | `citable_as_frame` |
| :--- | :--- | :--- |
| verified, supported, contested | true | true |
| coherent | **false** | **true** |
| located | false | true |
| derived | false | false |
| all others | false | false |

A frame is load-bearing and citable **as a frame**. It is never citable as evidence.

**Change.** A4 gains a second function; `skill.yaml`'s status table gains a column.

**Cost.** `coherent` becomes citable in a weaker sense — which is precisely the laundering risk the original guard existed to prevent. The split must therefore be enforced by type, not convention. If it is enforced by convention, X5 is worse resolved than left open.

### X6 — Store authority: A7 permits, A8 forbids · **R2**

**Resolution.** Adopt role/capability. `governor` is a **role** (who is acting). `Authority` is a **capability** (who is permitted). A store may hold the role and no capability.

Both artifacts already say this in comments. Neither manifest entry records it.

**Change.** `skill.yaml` gains `authority_model: {role: governor, capability: Authority, relation: "role does not imply capability"}`.

**Cost.** None to the artifacts. The manifest grows a distinction it should have had.

### X7 — Agda measure · **premised**

No action. Residuals X9 and X10, both resolved under F2.

### X8 — `erase` vs `filter` · **closed**

No action. Closed by A4 `differential` in 1.1.0.

### X9 — Secondary component governance · **R1**

**Resolution.** `located` governs in the `p = 0` fiber. That fiber is the re-reading regime: `pending` is empty, the only material is `located`, and the measure must be on `located`. But `located` **grows** under re-reading, so the measure there establishes non-termination, not termination.

This is not a defect. It is the measure reporting that the re-reading process is not a drain.

**Change.** `skill.yaml` gains `located_regime: {measure: located, establishes: non_termination}`.

**Cost.** The set now states explicitly that one of its two processes has no termination proof — which was already true and unstated.

### X10 — Rank justification · **R1**

**Resolution.** The rank is process-relative (F2). `pending` primary is not an assumption; it is a scope declaration for the drain. Inverting it is correct for the reading.

**Change.** `measure` becomes `measures: {drain: [pending, located], reading: [located, pending]}`.

**Cost.** The singular "the measure" disappears from the vocabulary. Every artifact that refers to "the measure" must say which.

### X11 — Colon as boundary mark · **R3**

**Resolution.** `:` is a **relation**, not a mark. A specification relates two segments; it does not terminate one.

**Evidence.** `segment("The drift is caused by unbalanced interpretations; the mechanism is absent: it leads away.")` returns three nodes, the middle one being `"the mechanism is absent:"` — a fragment, not a claim.

**Change.** Remove `:` from `MARKS` in A9. `skill.yaml` gains a `relations` table and removes `":"` from `marks`.

**Cost.** Node counts change, so D4's law changes with it.

### X12 — `differential()` STRUCTURAL semantics · **R3**

**Resolution.** The manifest is right; the code is wrong. STRUCTURAL requires B to have found nothing. A fourth outcome is needed for A silent **and** B tension.

**Truth table, current code:**

| A verdict | B tension | Returns | Manifest says |
| :--- | :--- | :--- | :--- |
| true | none | univocal | univocal ✓ |
| true | tension | located | located ✓ |
| false | none | univocal | univocal ✓ |
| false | tension | located | located ✓ |
| **none** | **none** | structural | structural ✓ |
| **none** | **tension** | **structural** | **undefined** ✗ |

**Proposed name:** `asymmetric` — A has no verdict, B located a tension. The differential reports a tension that could not be evaluated.

**Change.** A9 gains a branch; A4's `Outcome` gains a constructor; `skill.yaml` gains the fourth outcome.

**Cost.** A4's `outcome_exhaustive` theorem currently proves three disjuncts and must be extended to four.

### X13 — Capacity direction · **R2**

**Resolution.** Two options, with a recommendation.

| Option | Change | Cost |
| :--- | :--- | :--- |
| Declare A9 a subset | `skill.yaml` records the subset | A9 is no longer a reference for A7 |
| Implement the contract | A9 `overflow()` gains halving keyed on a new `differential` field | A9's API changes |

**Recommendation:** implement. A reference that is a subset of the contract it references is not a reference (F4).

**Cost.** A9's `Session` gains a field; D3's test must be rewritten regardless.

### X14 — Governor default · **R2**, depends on X6

**Resolution.** `governor` defaults to `"store"` within retention, matching A7. `overflow()` sets `"caller"`.

**Evidence of the current defect.** `Session(governor="caller")`; `overflow()` returns `s` unchanged within retention. A9 asserts the store never governs — A8's side of X6, adopted silently.

**Change.** A9 default and `overflow()` body.

**Cost.** None. It aligns A9 with A7 instead of with A8.

---

## 3. Resolutions — C

### C1 — Novelty comparison set · **R3**

**Resolution.** `comparison_set = session_dag`. Novelty is **session-relative**. A claim novel to the session is not thereby novel.

Three predicates replace the single fast-path check:

| Predicate | Question | Failure means |
| :--- | :--- | :--- |
| Repetition | Has this exact content appeared? | Not novel |
| Discovery | Does this introduce a term not in the session? | Not novel |
| Advance | Does this change a status already assigned? | Not novel |

Plus a degradation clause: if the corpus is unreadable, novelty is `no_status`, **not** "novel."

**Change.** `skill.yaml` `comparison_set: session_dag`; three predicates; degradation clause.

**Cost.** Novelty claims become weaker. They say "new to this session," not "new." That is the correct strength and it is lower than the original.

### C2 — External anchor unauditable · **R4**

**Resolution.** Cannot be resolved from inside. Record as a postulate.

The construction that would close it is a **calibration corpus** — a fixed set of adjudicated examples against which R1–R4 could be checked. That requires external material the skill does not have and cannot generate.

**Change.** `skill.yaml` gains `anchor: {kind: postulate, cost: "R1-R4 checked against an uninspectable referent"}`.

**Cost.** This is the one conflict that stays open by nature rather than by neglect. It is also the root of the dependency graph (§5).

### C3 — Governance boundary detector · **R3, proposed**

**Resolution.** A governance boundary is where a term carries **incompatible predicates** in two segments. Detector: for each term appearing in two or more segments, if the predicates attached to it cannot both hold, a boundary lies between them.

**Change.** `skill.yaml` `detector: term_predicate_incompatibility`.

**Cost.** The detector is syntactic and will over-fire on deliberate ambiguity — which is exactly the case the skill exists to handle. It is marked **proposed**, not derived, because no test establishes that it fires on real boundaries and not on productive ambiguity.

### C4 — Frame capture · **R1**

**Resolution.** Capture is **recorded, not detected**. The manifest's repair ("periodic external reference check") presumes C2's check, which cannot run.

**Change.** `failure_modes.frame_capture.repair` → `record_post_hoc`.

**Cost.** The failure mode is no longer repairable, only annotatable. That is a downgrade and should be recorded as one.

### C5 — Absence blindness · **R3, proposed**

**Resolution.** The sweep runs over **citable claims only**. For each, name what would have to be absent for it to be false, then check whether that absence is observable.

**Change.** `SKILL.md` step 4 gains an absence sweep; `skill.yaml` gains `absence_sweep: {scope: citable_claims, procedure: counterfactual_absence}`.

**Cost.** The sweep is expensive and unbounded. Restricting it to "load-bearing" claims requires a load-bearing predicate the set does not have — F1's second axis, again.

### C6 — Reopening located tension · **R1**, resolves with X9

**Resolution.** Reopening is the `p = 0` regime. A located tension may be reopened when `pending` is empty.

**Change.** `skill.yaml` `located: {reopenable: when_pending_empty}`.

**Cost.** Reopening is unbounded, which is X9's finding restated as a permission.

---

## 4. Resolutions — D

### D1 — Coq theorem false under its own type · **R3**

**Resolution.** `Segment := { marks : list Mark }` admits `marks = []`. Two empty-mark segments give `node_count = 2`, `total_marks = 0`, and the theorem asserts `2 <= 1`.

Two fixes:

| Fix | Statement | Faithfulness |
| :--- | :--- | :--- |
| **A** (recommended) | `forall ss, (forall s, In s ss -> mark_count s >= 1) -> node_count ss <= total_marks ss` | Faithful to intent: a segment without marks is not a segment |
| **B** (fallback) | `node_count ss <= total_marks ss + count_empty ss` | Total, but admits degenerate segments |

**Change.** A5 statement and proof.

**Cost.** The original `1 +` form is withdrawn. Note that A5 carries no "unverified" disclaimer, unlike A4 — so a reader of A5 alone would not learn the theorem is false rather than merely unproved.

### D2 — `debug_assert!` is not a guarantee · **R3**

**Resolution.** Three fixes, ranked by strength.

| Fix | Effect | Cost |
| :--- | :--- | :--- |
| Correct the doc comment | Honest | None |
| `assert!` | Panics in release | A panic is not a guarantee either |
| Return `Result` | Actual guarantee | Propagates to every caller |

**Recommendation:** `Result` for the guarantee, and the comment fix regardless.

**Change.** A8 `insert` signature.

**Cost.** Every caller changes. This is why X1's construction layer is conditional.

### D3 — Vacuous overflow test · **R3**

**Resolution.** Construct with `governor="store"`, assert it becomes `"caller"`. Add a within-retention case asserting it stays `"store"`.

**Change.** A10.

**Cost.** None.

### D4 — Weak bound test · **R3**

**Resolution.** Assert the exact law, verified over 55,987 exhaustive cases:

```
nodes = 0                                          if text.strip() == ""
nodes = marks + 1 - [text.rstrip()[-1] in MARKS]   otherwise
```

**Change.** A10.

**Cost.** The test becomes an equality, which is stricter and will fail on any future segmentation change. That is the point.

### D5 — STRUCTURAL unreachable · **R3**

**Resolution.** Draw `a_verdict` from `st.one_of(st.none(), st.booleans())`. Add the `asymmetric` case from X12.

**Change.** A10.

**Cost.** None.

---

## 5. Dependency graph

Resolutions are not independent. This is the order in which they can be adopted.

| Edge | Meaning |
| :--- | :--- |
| C2 → C4 | Capture cannot be detected without an anchor |
| C2 → C1 | Comparison-set adequacy depends on the anchor |
| D2 → X1 | The construction layer is conditional on build profile |
| X6 → X14 | The role/capability decision determines the default |
| X9 ↔ X10 ↔ C6 | One resolution, three entries (F2) |
| X11 → D4 | The exact law changes when `:` leaves `MARKS` |
| X12 → D5 | The test must cover the fourth outcome |
| X13 → D3 | The overflow test must be rewritten regardless |

**Root blocker:** C2. Two entries cannot be closed while it is open, and it cannot be closed from inside.

**Adoption order** (respecting edges): D2, D3, D4, D5 → X1, X11, X12, X13, X14 → X4, X5 → X6 → C3, C5 → X9, X10, C6 → C1, C4.

---

## 6. What cannot be resolved

| Item | Why | What would close it |
| :--- | :--- | :--- |
| C2 | The anchor is uninspectable from inside by construction | A calibration corpus of adjudicated examples |
| A1 TLA+ | No TLC or Apalache | Toolchain |
| A2 Quint | No `quint` | Toolchain |
| A3 Alloy | No Alloy Analyzer | Toolchain |
| A4 Lean 4 | No `lean` or Mathlib | Toolchain |
| A5 Coq | No `coqc` | Toolchain |
| A6 Agda | No `agda` | Toolchain |
| A7 Dafny | No `dafny` | Toolchain |
| A8 Rust | No `cargo` | Toolchain |
| A9, A10 Python | No `pytest` or `hypothesis` | Run under a stdlib substitute: 8 properties, 16,000 cases, 0 failures |

Nine of ten artifacts remain `verified: false` for a reason that is environmental, not substantive. C2 is the only conflict that is unresolvable in principle.

---

## 7. Proposed manifest delta

The minimum change to `skill.yaml` that adopts every R1 and R2 resolution and records every R3 as pending.

```yaml
version: 1.2.0
status: draft_partially_resolved

# F1 — role vs capability
authority_model:
  role: governor
  capability: Authority
  relation: "role does not imply capability"

statuses:
  verified:      {citable_as_evidence: true,  citable_as_frame: true}
  supported:     {citable_as_evidence: true,  citable_as_frame: true}
  contested:     {citable_as_evidence: true,  citable_as_frame: true}
  coherent:      {citable_as_evidence: false, citable_as_frame: true}
  located:       {citable_as_evidence: false, citable_as_frame: true}
  derived:       {citable_as_evidence: false, citable_as_frame: false}
  not_supported: {citable_as_evidence: false, citable_as_frame: false}
  contradicted:  {citable_as_evidence: false, citable_as_frame: false}
  incoherent:    {citable_as_evidence: false, citable_as_frame: false}
  no_status:     {citable_as_evidence: false, citable_as_frame: false}

# F2 — measure scope
measures:
  drain:    {components: [pending, located], rank: [pending, located], establishes: termination}
  reading:  {components: [located, pending], rank: [located, pending], establishes: non_termination}
located:
  reopenable: when_pending_empty

# F3 — proxy substitution
termination:
  comparison_set: session_dag
  predicates: [repetition, discovery, advance]
  degradation: "unreadable corpus -> no_status, never novel"

# F4 — reference vs contract
boundaries:
  marks:
    ".": closure
    ",": attachment
    "?": request_not_claim
    "!": emphasis_load
    ";": unnamed_relation
  relations:
    ":": specification
  governance:
    detector: term_predicate_incompatibility   # proposed, unverified

differential:
  outcomes:
    univocal:   {A: verdict,    B: no_tension}
    located:    {A: verdict,    B: tension}
    asymmetric: {A: no_verdict, B: tension}
    structural: {A: no_verdict, B: no_tension}

acyclicity:
  normative: property
  sites: {insertion: A9, construction: A8, model: [A1, A3]}

edge_bound: quadratic

anchor:
  kind: postulate
  cost: "R1-R4 checked against an uninspectable referent"

failure_modes:
  frame_capture: {repair: record_post_hoc}
```

---

## 8. Status table

| Claim | Status | Basis |
| :--- | :--- | :--- |
| 25 entries: 14 X, 6 C, 5 D | **Verified** | `CONFLICTS.md` read this turn |
| 22 resolvable, 1 blocked, 2 no-action | **Derived** | Class assignment in §0.3 |
| F1 collapses X5, X6, X14 | **Coherent** | Structural argument; both artifacts' comments support it |
| F2 collapses X9, X10, C6 | **Coherent** | Structural argument; A6's own limits section supports it |
| F3 collapses X3 into C1 | **Coherent** | Structural argument |
| F4 collapses X11, X13, D4 | **Supported** | Three executed observations |
| `segment()` returns 3 nodes on the X11 probe | **Verified** | Executed |
| `differential(None, "tension")` → STRUCTURAL | **Verified** | Executed; truth table in X12 |
| `overflow()` has no halving branch | **Verified** | Source read |
| `governor` defaults to `"caller"` | **Verified** | Executed |
| D1 counterexample holds | **Verified** | Constructed |
| Exact segmentation law | **Verified** | 55,987 exhaustive cases, 0 violations |
| Edge bound is quadratic | **Derived** | From `insert` accepting arbitrary parents |
| C3 detector works | **No status** | Proposed, untested |
| C5 sweep works | **No status** | Proposed, untested |
| Any resolution is adopted | **No status** | None is in `skill.yaml` yet |
| C2 can be closed | **Contradicted** | Uninspectable by construction |

---

## 9. What this file does not do

- **It does not decide.** Every entry is a proposal. Adoption requires a manifest edit and a version bump.
- **It does not verify the formal artifacts.** Nine of ten remain unchecked for environmental reasons (§6).
- **It does not close C2.** That one is unresolvable in principle, and pretending otherwise would be the exact failure the skill was built to catch.
- **It does not claim the four findings are complete.** They are the collapses I can see. A fifth may exist that this review did not reach.
