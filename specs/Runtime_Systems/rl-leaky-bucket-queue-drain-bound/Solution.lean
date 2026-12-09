-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #942)

import Spec
open Autoprize

theorem step_cap (s : LeakyState) (op : LeakyOp) : (stepLeaky s op).cap = s.cap := by
  cases op with
  | arrive k =>
    by_cases h : s.depth + k ≤ s.cap
    · simp [stepLeaky, h]
    · simp [stepLeaky, h]
  | drain d => rfl

theorem step_inv (n : Nat) (s : LeakyState) (op : LeakyOp)
    (h1 : s.depth ≤ s.cap) (h2 : s.depth + s.drained = n + s.accepted) :
    (stepLeaky s op).depth ≤ (stepLeaky s op).cap ∧
    (stepLeaky s op).depth + (stepLeaky s op).drained = n + (stepLeaky s op).accepted := by
  cases op with
  | arrive k =>
    by_cases h : s.depth + k ≤ s.cap
    · have e : stepLeaky s (.arrive k)
          = { s with depth := s.depth + k, accepted := s.accepted + k } := by
        simp [stepLeaky, h]
      rw [e]
      refine ⟨h, ?_⟩
      show s.depth + k + s.drained = n + (s.accepted + k)
      omega
    · have e : stepLeaky s (.arrive k) = s := by
        simp [stepLeaky, h]
      rw [e]
      exact ⟨h1, h2⟩
  | drain d =>
    show s.depth - Nat.min d s.depth ≤ s.cap ∧
      s.depth - Nat.min d s.depth + (s.drained + Nat.min d s.depth) = n + s.accepted
    have hm : Nat.min d s.depth ≤ s.depth := Nat.min_le_right d s.depth
    generalize Nat.min d s.depth = m at hm ⊢
    constructor <;> omega

theorem run_inv (n : Nat) (ops : List LeakyOp) : ∀ (s : LeakyState),
    s.depth ≤ s.cap → s.depth + s.drained = n + s.accepted →
    (ops.foldl stepLeaky s).cap = s.cap ∧
    (ops.foldl stepLeaky s).depth ≤ (ops.foldl stepLeaky s).cap ∧
    (ops.foldl stepLeaky s).depth + (ops.foldl stepLeaky s).drained
      = n + (ops.foldl stepLeaky s).accepted := by
  induction ops with
  | nil => intro s h1 h2; exact ⟨rfl, h1, h2⟩
  | cons op rest ih =>
    intro s h1 h2
    have hs := step_inv n s op h1 h2
    have hr := ih (stepLeaky s op) hs.1 hs.2
    exact ⟨Eq.trans hr.1 (step_cap s op), hr.2.1, hr.2.2⟩

theorem solution : Statement := by
  unfold Statement
  intro cap init ops hinit
  intro s0 sf
  have h := run_inv init ops { cap := cap, depth := init, accepted := 0, drained := 0 } hinit rfl
  have h3 := h.2.1
  rw [h.1] at h3
  exact ⟨h3, h.2.2⟩
