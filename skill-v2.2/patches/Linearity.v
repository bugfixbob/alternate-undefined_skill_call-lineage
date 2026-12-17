(* Proposed replacement for artifacts/Linearity.v (claim-reading-under-frame V2.2; unchanged since V2.0).
   artifacts/Linearity.v lives in bugfixbob/undefined_skill_call, not in this
   repository.
   CHECKED 2026-12-17 with coqc 8.18.0: compiles, and `Print Assumptions
   nodes_linear_in_marks` reports "Closed under the global context" (no axioms).

   Bound chosen by the owner on 2026-12-17: only the last segment may carry no
   marks. This matches patches/segment.py, where every node but the final one
   ends in a run of boundary marks. The 1.1.0 statement (no hypothesis) is
   false: two segments with no marks give 2 <= 1. *)

Require Import List Arith Lia.
Import ListNotations.

Inductive Mark : Type :=
  | Period | Comma | Question | Bang | Semicolon.
  (* Colon removed in V2.0: it is a relation inside a node, not a boundary. *)

Record Segment : Type := { marks : list Mark }.

Definition mark_count (s : Segment) : nat := length (marks s).
Definition node_count (ss : list Segment) : nat := length ss.
Definition total_marks (ss : list Segment) : nat :=
  fold_right (fun s acc => mark_count s + acc) 0 ss.

Theorem nodes_linear_in_marks :
  forall ss,
    (forall s, In s (removelast ss) -> 1 <= mark_count s) ->
    node_count ss <= 1 + total_marks ss.
Proof.
  induction ss as [| s rest IH]; intro H.
  - unfold node_count, total_marks. simpl. lia.
  - destruct rest as [| s' rest'].
    + unfold node_count, total_marks. simpl. lia.
    + assert (Hs : 1 <= mark_count s).
      { apply H. simpl. left. reflexivity. }
      assert (Hr : forall x, In x (removelast (s' :: rest')) -> 1 <= mark_count x).
      { intros x Hx. apply H. simpl. right. exact Hx. }
      specialize (IH Hr).
      unfold node_count, total_marks, mark_count in *.
      simpl in *. lia.
Qed.

(* WHAT THIS DOES NOT ESTABLISH (X4): it bounds NODES, not EDGES. Under
   fan-out the edge set can grow faster than linearly. *)
