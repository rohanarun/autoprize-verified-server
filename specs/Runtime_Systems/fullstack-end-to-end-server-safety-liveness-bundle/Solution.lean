-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #529)

import Spec
open Autoprize

/-! Proof for autoprize challenge `fullstack-end-to-end-server-safety-liveness-bundle`.
  `ServerInv cap s` bundles the four safety facts plus `s.quotaCap = cap` (no op changes the cap).
  It holds initially, every step preserves it, so it holds after any `foldl` of steps. -/

def ServerInv (cap : Nat) (s : FullServerState) : Prop :=
  s.quotaCap = cap ∧ s.quotaUsed ≤ cap ∧ s.walKeys.length = s.quotaUsed ∧
    s.auditCount = s.walKeys.length ∧ s.flushedLsn ≤ s.walKeys.length

theorem step_inv (cap : Nat) (s : FullServerState) (op : FullServerOp) (h : ServerInv cap s) :
    ServerInv cap (stepFullServer s op) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  cases op with
  | handleReq t r k =>
    simp only [stepFullServer]
    split
    · rename_i hc
      have hlt : s.quotaUsed < s.quotaCap := by
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
        exact hc.1.2
      refine ⟨h1, ?_, ?_, ?_, ?_⟩
      · show s.quotaUsed + 1 ≤ cap; omega
      · show (k :: s.walKeys).length = s.quotaUsed + 1; simp [List.length_cons]; omega
      · show s.auditCount + 1 = (k :: s.walKeys).length; simp [List.length_cons]; omega
      · show s.flushedLsn ≤ (k :: s.walKeys).length; simp [List.length_cons]; omega
    · exact ⟨h1, h2, h3, h4, h5⟩
  | fsyncWal => exact ⟨h1, h2, h3, h4, Nat.le_refl _⟩
  | startDrain => exact ⟨h1, h2, h3, h4, h5⟩

theorem fold_inv (cap : Nat) (ops : List FullServerOp) (s : FullServerState) (h : ServerInv cap s) :
    ServerInv cap (ops.foldl stepFullServer s) := by
  induction ops generalizing s with
  | nil => exact h
  | cons op ops ih => exact ih _ (step_inv cap s op h)

theorem solution : Statement := by
  intro cap ops
  have h := fold_inv cap ops
    { quotaCap := cap, draining := false, quotaUsed := 0
      walKeys := [], auditCount := 0, flushedLsn := 0 } ⟨rfl, Nat.zero_le _, rfl, rfl, Nat.le_refl _⟩
  obtain ⟨_, a, b, c, d⟩ := h
  exact ⟨a, b, c, d⟩
