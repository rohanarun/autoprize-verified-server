-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1766)

import Spec
open Autoprize

theorem valid_hints_iff (n : Nat) : PSlhDsa128f6ValidHints n = true ↔ n ≤ 22 := by
  unfold PSlhDsa128f6ValidHints
  exact ⟨of_decide_eq_true, decide_eq_true⟩

theorem solution : Statement := by
  intro a b h
  have h' : a + b ≤ 22 := (valid_hints_iff (a + b)).mp h
  exact ⟨(valid_hints_iff a).mpr (by omega), (valid_hints_iff b).mpr (by omega)⟩
