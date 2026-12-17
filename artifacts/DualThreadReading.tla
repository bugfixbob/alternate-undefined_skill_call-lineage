---------------------------- MODULE DualThreadReading ----------------------------
EXTENDS Naturals, FiniteSets, Sequences

CONSTANTS Segments, Rationals, MaxRetention

VARIABLES phase, dag, pending, located, timeFrame, retentionCap, governor, rootHash

vars == <<phase, dag, pending, located, timeFrame, retentionCap, governor, rootHash>>

Phase == {"segment", "read", "differential", "link", "check", "overflow", "done"}

\* A node is identified by its content hash. Equal content and equal parent
\* hashes are the same node. This is the dedup guarantee and the recursion bound.
Node == [hash: STRING, seg: STRING, parents: SUBSET STRING]

TypeInvariant ==
    /\ phase \in Phase
    /\ dag \in SUBSET Node
    /\ pending \subseteq Segments
    /\ located \subseteq Segments
    /\ timeFrame \in Nat
    /\ retentionCap \in Nat
    /\ governor \in {"caller", "store"}

Init ==
    /\ phase = "segment"
    /\ dag = {}
    /\ pending = Segments
    /\ located = {}
    /\ timeFrame = 0
    /\ retentionCap = MaxRetention
    /\ governor = "caller"
    /\ rootHash = "empty"

\* One node per segment. Marks are boundary events inside a segment, never
\* additional nodes. This is the linearity bound, proved in Coq (A5).
Segment ==
    /\ phase = "segment"
    /\ phase' = "read"
    /\ UNCHANGED <<dag, pending, located, timeFrame, retentionCap, governor, rootHash>>

\* Thread A evaluates; thread B refuses to. The differential is the divergence,
\* never the average.
Read ==
    /\ phase = "read"
    /\ phase' = "differential"
    /\ UNCHANGED <<dag, pending, located, timeFrame, retentionCap, governor, rootHash>>

\* Located is a sink: a located segment leaves `pending` and never re-enters.
\* Set difference, not erase — this is the filter semantics settled in X8.
Differential ==
    /\ phase = "differential"
    /\ \E s \in pending:
         /\ pending' = pending \ {s}
         /\ located' = located \cup {s}
    /\ phase' = "link"
    /\ UNCHANGED <<dag, timeFrame, retentionCap, governor, rootHash>>

\* Content-addressed insert with dedup.
Link ==
    /\ phase = "link"
    /\ \E n \in Node:
         /\ \A m \in dag: m.hash = n.hash => m = n
         \* V2.2 (draft): parents must already be in the DAG and a node may not
         \* name itself. Without these TLC finds a self-loop at the first Link.
         /\ n.hash \notin n.parents
         /\ n.parents \subseteq {m.hash : m \in dag}
         /\ dag' = dag \cup {n}
    /\ phase' = "check"
    /\ UNCHANGED <<pending, located, timeFrame, retentionCap, governor, rootHash>>

\* The rationals are fixed before the loop begins and are not redefined by it.
\*
\* F13 FIX (recovery 2026-12-16): the original action omitted UNCHANGED for all
\* seven non-phase variables. In TLA+ an unmentioned primed variable is
\* unconstrained, so the original Check admitted a transition setting `dag`,
\* `pending`, `located`, `timeFrame`, `retentionCap`, `governor` and `rootHash`
\* to arbitrary values. Acyclic, AuthorityNotInStore and SinkInvariant are all
\* stated as invariants of Spec and none is preserved by that transition, so
\* none of the three was inductive. The UNCHANGED clause below restores all
\* three. This is the only change to this file.
\* V2.2 (draft): each exit is taken only when its target can move. Without the
\* guards TLC finds deadlock at "overflow" (timeFrame never exceeds the cap)
\* and at "differential" (re-entered with pending empty).
Check ==
    /\ phase = "check"
    /\ \/ /\ pending # {}
          /\ phase' = "read"
       \/ /\ timeFrame > retentionCap
          /\ phase' = "overflow"
    /\ UNCHANGED <<dag, pending, located, timeFrame, retentionCap, governor, rootHash>>

\* Authority moves outward to the caller, never upward to the store.
Overflow ==
    /\ phase = "overflow"
    /\ timeFrame > retentionCap
    /\ governor' = "caller"
    /\ retentionCap' \in 1..MaxRetention
    /\ phase' = "done"
    /\ UNCHANGED <<dag, pending, located, timeFrame, rootHash>>

\* Novelty is the exit. No novel content means the pass was not a step.
Terminate ==
    /\ phase = "check"
    /\ pending = {}
    /\ phase' = "done"
    /\ UNCHANGED <<dag, pending, located, timeFrame, retentionCap, governor, rootHash>>

Next == Segment \/ Read \/ Differential \/ Link \/ Check \/ Overflow \/ Terminate

Spec == Init /\ [][Next]_vars /\ WF_vars(Next)

\* SAFETY -------------------------------------------------------------------

\* The DAG is acyclic.
Acyclic == \A n \in dag: n.hash \notin n.parents

\* The store may govern only while the session is within retention.
AuthorityNotInStore == governor = "store" => timeFrame <= retentionCap

\* No segment is both pending and located.
SinkInvariant == located \cap pending = {}

\* LIVENESS -----------------------------------------------------------------

\* Under weak fairness the session reaches "done".
\* NOTE (X3): this is fairness-based liveness. Agda proves measure decrease;
\* Python checks hash stability. The three can disagree and nothing here
\* establishes which governs.
\* V2.2 (draft): `phase ~> "done"` is not a formula (phase is a string); TLC
\* rejects it. Stated here as drain termination: `pending` is never refilled in
\* this model, so this is not a claim that an open process ends (X10-2.0.0).
Terminates == <>(phase = "done")

\* WHAT THIS DOES NOT ESTABLISH ----------------------------------------------
\* 1. That `located` is bounded. It grows by one per differential step.
\* 2. That the p = 0 fiber terminates. No action is productive there.
\* 3. That the open process terminates. If `pending` can be replenished —
\*    which the novelty motive requires — Terminates does not apply.

=============================================================================
