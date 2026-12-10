-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1965)

import Spec
open Autoprize

theorem valid_hints_iff (n : Nat) : PSlhDsa192s6ValidHints n = true ↔ n ≤ 7 := by
  unfold PSlhDsa192s6ValidHints
  simp only [decide_eq_true_eq]

theorem solution : Statement := by
  intro a b h
  rw [valid_hints_iff] at h
  rw [valid_hints_iff, valid_hints_iff]
  exact ⟨by omega, by omega⟩
