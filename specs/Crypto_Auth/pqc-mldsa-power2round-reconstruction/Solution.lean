-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1107)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro r
  simp only [power2Round, Int.ofNat_eq_coe]
  by_cases h : r % 8192 ≤ 4096
  · rw [if_pos h]
    omega
  · rw [if_neg h]
    omega
