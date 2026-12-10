-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1098)
-- Auto-wired verbatim from specs/Runtime_Systems/fullstack-wal-fsync-ack-durability/Solution.lean (sha256:64e7cd54285a92dd)

import CommunityProofs.WalDurability.Spec

namespace Community.WalDurability

namespace Autoprize

def WalInv (s : WalState) : Prop := s.ackedLsn ≤ s.flushedLsn ∧ s.flushedLsn ≤ s.appendedLsn

theorem step_inv (s : WalState) (o : WalOp) (h : WalInv s) : WalInv (stepWal s o) := by
  obtain ⟨h1, h2⟩ := h
  cases o with
  | append n => simp only [stepWal, WalInv] <;> omega
  | fsync => simp only [stepWal, WalInv] <;> omega
  | ackHttp lsn =>
    simp only [stepWal, WalInv]
    by_cases hl : lsn ≤ s.flushedLsn
    · simp only [if_pos hl]
      constructor
      · exact Nat.max_le.mpr ⟨h1, hl⟩
      · exact h2
    · simp only [if_neg hl]
      exact ⟨h1, h2⟩
  | crashRecover => simp only [stepWal, WalInv] <;> omega

theorem fold_inv (ops : List WalOp) (s : WalState) (h : WalInv s) :
    WalInv (ops.foldl stepWal s) := by
  induction ops generalizing s with
  | nil => exact h
  | cons o os ih =>
    show WalInv (os.foldl stepWal (stepWal s o))
    exact ih (stepWal s o) (step_inv s o h)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro ops
  have h := Autoprize.fold_inv ops { appendedLsn := 0, flushedLsn := 0, ackedLsn := 0 }
    ⟨Nat.le_refl 0, Nat.le_refl 0⟩
  simpa [Autoprize.runWal, Autoprize.WalInv] using h

end Community.WalDurability
