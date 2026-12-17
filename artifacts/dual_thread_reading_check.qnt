// V2.2: instance for simulating dual_thread_reading.qnt. Not part of the spec.
// Run (TypeScript backend; no download needed):
//   quint run dual_thread_reading_check.qnt --backend=typescript \
//     --invariant=noStuck --max-steps=40 --max-samples=3000
// Checked 2026-12-17 with quint 0.35.0: sinkInv, storeInv and noStuck hold in
// 3,000 runs each, and every run reaches Done. storeInv holds vacuously: no
// action sets governor to Store or advances timeFrame.
module dual_thread_reading_check {
  import dual_thread_reading(Segments = Set("s1","s2"), MaxRetention = 3).* from "./dual_thread_reading"
  val sinkInv = located.intersect(pending) == Set()
  val storeInv = governor == Store implies timeFrame <= retentionCap
  val noStuck = not(phase == Differential and pending == Set())
}
