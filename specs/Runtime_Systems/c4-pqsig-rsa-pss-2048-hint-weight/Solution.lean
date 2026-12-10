-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1748)

import Spec
open Autoprize

theorem hint_bound_left (a b : Nat) (h : a + b ≤ 32) : a ≤ 32 := by
  omega

theorem hint_bound_right (a b : Nat) (h : a + b ≤ 32) : b ≤ 32 := by
  omega

theorem solution : Statement := by
  unfold Statement PRsaPss20486ValidHints
  intro a b h
  simp only [decide_eq_true_eq] at h ⊢
  exact ⟨hint_bound_left a b h, hint_bound_right a b h⟩
