module dual_thread_reading {
  // ---------------------------------------------------------------------------
  // F12 FIX (recovery 2026-12-16)
  //
  // The recovered model declared seven phases but wired only two transitions:
  //   segment      : Segment -> Read
  //   differential : Read    -> Link
  // No action was guarded on Link or Check, so Check, Overflow and Done were
  // unreachable, `overflow` and `terminate` were dead actions, and the model
  // deadlocked at Link. `storeBound` and `sinkInvariant` were therefore
  // evaluated over two transitions and established nothing about overflow,
  // termination or store governance.
  //
  // Added: `read` (Read -> Differential), `link` (Link -> Check) and `check`
  // (Check -> Read). `differential`'s guard moved from Read to Differential so
  // the phase it was skipping is now traversed. The phase graph now matches
  // DualThreadReading.tla:
  //   Segment -> Read -> Differential -> Link -> Check -> {Read, Overflow, Done}
  //
  // No variable, type or temporal property was changed.
  // ---------------------------------------------------------------------------

  type Phase = | Segment | Read | Differential | Link | Check | Overflow | Done
  type Governor = | Caller | Store
  // V2.2 (draft): Asymmetric added to match the four outcomes of SKILL.md Step 3
  // (X12). No variable carries an Outcome, so this changes no behaviour.
  type Outcome = | Univocal | Located | Asymmetric | Structural

  const Segments: Set[str]
  const MaxRetention: int

  var phase: Phase
  var pending: Set[str]
  var located: Set[str]
  var timeFrame: int
  var retentionCap: int
  var governor: Governor

  action init = all {
    phase' = Segment,
    pending' = Segments,
    located' = Set(),
    timeFrame' = 0,
    retentionCap' = MaxRetention,
    governor' = Caller,
  }

  action segment = all {
    phase == Segment,
    phase' = Read,
    pending' = pending,
    located' = located,
    timeFrame' = timeFrame,
    retentionCap' = retentionCap,
    governor' = governor,
  }

  // ADDED (F12). Thread A evaluates; thread B refuses to. The divergence is
  // recorded at `differential`, not here.
  action read = all {
    phase == Read,
    phase' = Differential,
    pending' = pending,
    located' = located,
    timeFrame' = timeFrame,
    retentionCap' = retentionCap,
    governor' = governor,
  }

  // Located is a sink: the differential removes from pending and adds to
  // located, and no action reverses that. Set difference, matching TLA+.
  // GUARD CHANGED (F12): Read -> Differential.
  action differential = {
    nondet s = pending.oneOf()
    all {
      phase == Differential,
      pending' = pending.exclude(Set(s)),
      located' = located.union(Set(s)),
      phase' = Link,
      timeFrame' = timeFrame,
      retentionCap' = retentionCap,
      governor' = governor,
    }
  }

  // ADDED (F12). Content-addressed insert with dedup. The Quint model carries
  // no DAG variable, so this action advances the phase only; the dedup
  // guarantee lives in reference.py and authority.rs, not here.
  action link = all {
    phase == Link,
    phase' = Check,
    pending' = pending,
    located' = located,
    timeFrame' = timeFrame,
    retentionCap' = retentionCap,
    governor' = governor,
  }

  // ADDED (F12). The rationals are fixed before the loop begins and are not
  // redefined by it. This is the back edge that makes Check reachable and
  // therefore makes overflow and terminate live.
  // V2.2 (draft): guarded on pending != Set(). Without it the model takes the
  // back edge with nothing pending and deadlocks at Differential.
  action check = all {
    phase == Check,
    pending != Set(),
    phase' = Read,
    pending' = pending,
    located' = located,
    timeFrame' = timeFrame,
    retentionCap' = retentionCap,
    governor' = governor,
  }

  action overflow = {
    nondet newCap = 1.to(MaxRetention).oneOf()
    all {
      phase == Check,
      timeFrame > retentionCap,
      governor' = Caller,
      retentionCap' = newCap,
      phase' = Overflow,
      pending' = pending,
      located' = located,
      timeFrame' = timeFrame,
    }
  }

  action terminate = all {
    phase == Check,
    pending == Set(),
    pending' = pending,
    phase' = Done,
    located' = located,
    timeFrame' = timeFrame,
    retentionCap' = retentionCap,
    governor' = governor,
  }

  action step = any { segment, read, differential, link, check, overflow, terminate }

  temporal sinkInvariant = always(located.intersect(pending) == Set())
  temporal storeBound = always(governor == Store implies timeFrame <= retentionCap)
}
