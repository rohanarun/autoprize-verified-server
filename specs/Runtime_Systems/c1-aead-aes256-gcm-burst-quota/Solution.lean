-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1330)

import Spec
open Autoprize

theorem apply_of_can (used chunk cap : Nat) (hc : used + chunk ≤ cap) :
    PAes256Gcm7Apply used chunk cap = used + chunk := by
  unfold PAes256Gcm7Apply PAes256Gcm7CanEncrypt
  rw [if_pos (decide_eq_true hc)]

theorem apply_of_not_can (used chunk cap : Nat) (hc : ¬ (used + chunk ≤ cap)) :
    PAes256Gcm7Apply used chunk cap = used := by
  unfold PAes256Gcm7Apply PAes256Gcm7CanEncrypt
  rw [if_neg (fun h' => hc (of_decide_eq_true h'))]

theorem solution : Statement := by
  intro used chunk cap h
  by_cases hc : used + chunk ≤ cap
  · rw [apply_of_can used chunk cap hc]
    exact ⟨hc, Nat.le_add_right _ _⟩
  · rw [apply_of_not_can used chunk cap hc]
    exact ⟨h, Nat.le_refl _⟩
