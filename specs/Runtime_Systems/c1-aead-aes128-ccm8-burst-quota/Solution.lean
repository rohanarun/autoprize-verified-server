-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1267)

import Spec
open Autoprize

theorem apply_bounds (used chunk cap : Nat) (h : used ≤ cap) :
    PAes128Ccm87Apply used chunk cap ≤ cap ∧ used ≤ PAes128Ccm87Apply used chunk cap := by
  unfold PAes128Ccm87Apply PAes128Ccm87CanEncrypt
  by_cases hc : used + chunk ≤ cap
  · rw [if_pos (by simp [hc])]
    omega
  · rw [if_neg (by simp [hc])]
    omega

theorem solution : Statement := by
  intro used chunk cap h
  exact apply_bounds used chunk cap h
