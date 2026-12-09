-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #540)

import Spec
open Autoprize

/-! Proof for autoprize challenge `paxos-two-phase-commit-agreement`.
  Invariant `TPInv`: once the coordinator has committed, every participant below `n` is prepared
  or committed. Each step preserves it; reachability by induction; the conclusion follows. -/

def TPInv (n : Nat) (s : TwoPCState) : Prop :=
  s.coord = CoordState.committed →
    ∀ i, i < n → s.parts i = PartState.prepared ∨ s.parts i = PartState.committed

theorem tp_step (n : Nat) (s t : TwoPCState) (hs : TPInv n s) (h : TwoPCStep n s t) : TPInv n t := by
  intro hc i hi
  cases h with
  | prepare j hw =>
    simp only at hc ⊢
    by_cases hij : i = j
    · subst hij; simp
    · simp [hij]; exact hs hc i hi
  | localAbort j hw =>
    simp only at hc ⊢
    by_cases hij : i = j
    · subst hij
      rcases hs hc i hi with h1 | h1 <;> rw [hw] at h1 <;> cases h1
    · simp [hij]; exact hs hc i hi
  | coordCommit hInit hAll => exact Or.inl (hAll i hi)
  | coordAbort hInit => simp at hc
  | partCommit j hC hP =>
    simp only at hc ⊢
    by_cases hij : i = j
    · subst hij; simp
    · simp [hij]; exact hs hc i hi
  | partAbort j hA =>
    simp only at hc
    rw [hA] at hc; cases hc

theorem tp_reach (n : Nat) (s0 s : TwoPCState) (h0 : TPInv n s0) (h : TwoPCReach n s0 s) :
    TPInv n s := by
  induction h with
  | refl => exact h0
  | step _ hstep ih => exact tp_step n _ _ ih hstep

theorem solution : Statement := by
  intro n s i hi hr hc
  have h0 : TPInv n ⟨CoordState.init, fun _ => PartState.working⟩ := by
    intro hc0; cases hc0
  rcases tp_reach n _ s h0 hr hc i hi with h | h <;> rw [h] <;> decide
