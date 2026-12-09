-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1063)

import Spec

namespace Autoprize

theorem step_outbox (s : OutboxState) (op : OutboxOp)
    (h : s.outboxPending + s.delivered = s.totalCommitted) :
    (stepOutbox s op).outboxPending + (stepOutbox s op).delivered
      = (stepOutbox s op).totalCommitted := by
  cases op with
  | commitEvent =>
      simp only [stepOutbox]
      omega
  | dispatchOk =>
      simp only [stepOutbox]
      by_cases hc : 0 < s.outboxPending
      · rw [if_pos hc]
        simp only [OutboxState.outboxPending, OutboxState.delivered, OutboxState.totalCommitted]
        omega
      · rw [if_neg hc]
        exact h
  | workerRestart =>
      simp only [stepOutbox]
      exact h

theorem fold_outbox (ops : List OutboxOp) (s : OutboxState)
    (h : s.outboxPending + s.delivered = s.totalCommitted) :
    (ops.foldl stepOutbox s).outboxPending + (ops.foldl stepOutbox s).delivered
      = (ops.foldl stepOutbox s).totalCommitted := by
  induction ops generalizing s with
  | nil => exact h
  | cons op rest ih => exact ih (stepOutbox s op) (step_outbox s op h)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro ops
  exact Autoprize.fold_outbox ops
    { totalCommitted := 0, outboxPending := 0, delivered := 0, restarts := 0 } rfl
