-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #804)

import Spec
open Autoprize

def PoolInv (maxC maxP : Nat) (p : ConnPool) : Prop :=
  p.maxConns = maxC ∧ p.maxPending = maxP ∧
  p.activeConns ≤ p.maxConns ∧ p.pendingReqs ≤ p.maxPending

theorem poolInv_init (maxC maxP : Nat) :
    PoolInv maxC maxP { maxConns := maxC, maxPending := maxP, activeConns := 0, pendingReqs := 0 } := by
  unfold PoolInv
  exact ⟨rfl, rfl, Nat.zero_le _, Nat.zero_le _⟩

theorem poolOp_preserves (maxC maxP : Nat) (p q : ConnPool)
    (hstep : PoolOp p q) (hinv : PoolInv maxC maxP p) : PoolInv maxC maxP q := by
  cases hstep with
  | openConn h =>
    obtain ⟨h1, h2, h3, h4⟩ := hinv
    exact ⟨h1, h2, by dsimp only; omega, h4⟩
  | queueReq hF hQ =>
    obtain ⟨h1, h2, h3, h4⟩ := hinv
    exact ⟨h1, h2, h3, by dsimp only; omega⟩
  | releaseToQueued hA hQ =>
    obtain ⟨h1, h2, h3, h4⟩ := hinv
    exact ⟨h1, h2, h3, by dsimp only; omega⟩
  | releaseIdle hA hN =>
    obtain ⟨h1, h2, h3, h4⟩ := hinv
    exact ⟨h1, h2, by dsimp only; omega, h4⟩

theorem reach_preserves (maxC maxP : Nat) (p q : ConnPool)
    (hr : PoolOpReach p q) : PoolInv maxC maxP p → PoolInv maxC maxP q := by
  induction hr with
  | refl _ => intro hinv; exact hinv
  | step hs _ ih => intro hinv; exact ih (poolOp_preserves maxC maxP _ _ hs hinv)

theorem solution : Statement := by
  intro maxC maxP p hr
  have h := reach_preserves maxC maxP _ p hr (poolInv_init maxC maxP)
  obtain ⟨h1, h2, h3, h4⟩ := h
  exact ⟨by omega, by omega⟩
