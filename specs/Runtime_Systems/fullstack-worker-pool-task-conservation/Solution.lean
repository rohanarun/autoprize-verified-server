-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1100)

import Spec

namespace Autoprize

theorem wk_step (workers : Nat) (s : WorkerPool) (op : WorkerOp)
    (h1 : s.workers = workers)
    (h2 : s.inFlight ≤ workers)
    (h3 : s.queued + s.inFlight + s.completed + s.failed + s.cancelled = s.submitted) :
    (stepWorker s op).workers = workers ∧
    (stepWorker s op).inFlight ≤ workers ∧
    (stepWorker s op).queued + (stepWorker s op).inFlight + (stepWorker s op).completed +
      (stepWorker s op).failed + (stepWorker s op).cancelled = (stepWorker s op).submitted := by
  cases op with
  | submit =>
      simp only [stepWorker]
      refine ⟨?_, ?_, ?_⟩
      · exact h1
      · show s.inFlight ≤ workers
        exact h2
      · show s.queued + 1 + s.inFlight + s.completed + s.failed + s.cancelled
            = s.submitted + 1
        omega
  | start =>
      simp only [stepWorker]
      split
      · rename_i hc
        have hb := hc
        rw [Bool.and_eq_true] at hb
        have hlt : s.inFlight < s.workers := of_decide_eq_true hb.2
        have hq : 0 < s.queued := of_decide_eq_true hb.1
        refine ⟨?_, ?_, ?_⟩
        · exact h1
        · show s.inFlight + 1 ≤ workers
          omega
        · show (s.queued - 1) + (s.inFlight + 1) + s.completed + s.failed + s.cancelled
              = s.submitted
          omega
      · exact ⟨h1, h2, h3⟩
  | complete =>
      simp only [stepWorker]
      split
      · refine ⟨?_, ?_, ?_⟩
        · exact h1
        · show s.inFlight - 1 ≤ workers
          omega
        · show s.queued + (s.inFlight - 1) + (s.completed + 1) + s.failed + s.cancelled
              = s.submitted
          omega
      · exact ⟨h1, h2, h3⟩
  | fail =>
      simp only [stepWorker]
      split
      · refine ⟨?_, ?_, ?_⟩
        · exact h1
        · show s.inFlight - 1 ≤ workers
          omega
        · show s.queued + (s.inFlight - 1) + s.completed + (s.failed + 1) + s.cancelled
              = s.submitted
          omega
      · exact ⟨h1, h2, h3⟩
  | cancelQueued =>
      simp only [stepWorker]
      split
      · refine ⟨?_, ?_, ?_⟩
        · exact h1
        · show s.inFlight ≤ workers
          exact h2
        · show (s.queued - 1) + s.inFlight + s.completed + s.failed + (s.cancelled + 1)
              = s.submitted
          omega
      · exact ⟨h1, h2, h3⟩

theorem wk_fold (workers : Nat) :
    ∀ (ops : List WorkerOp) (s : WorkerPool),
      s.workers = workers →
      s.inFlight ≤ workers →
      s.queued + s.inFlight + s.completed + s.failed + s.cancelled = s.submitted →
      (ops.foldl stepWorker s).inFlight ≤ workers ∧
      (ops.foldl stepWorker s).queued + (ops.foldl stepWorker s).inFlight +
        (ops.foldl stepWorker s).completed + (ops.foldl stepWorker s).failed +
        (ops.foldl stepWorker s).cancelled = (ops.foldl stepWorker s).submitted
  | [], s, h1, h2, h3 => by
      simp only [List.foldl_nil]
      exact ⟨h2, h3⟩
  | op :: ops, s, h1, h2, h3 => by
      rw [List.foldl_cons]
      obtain ⟨k1, k2, k3⟩ := wk_step workers s op h1 h2 h3
      exact wk_fold workers ops (stepWorker s op) k1 k2 k3

end Autoprize

theorem solution : Autoprize.Statement := by
  intro workers ops
  dsimp only
  exact Autoprize.wk_fold workers ops _ rfl (by simp) (by simp)
