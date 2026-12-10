-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1765)

import Spec
open Autoprize

theorem solution : Statement := by
  intro a b h
  unfold PMlDsa446ValidHints at *
  have h' : a + b ≤ 4 := of_decide_eq_true h
  exact ⟨decide_eq_true (by omega), decide_eq_true (by omega)⟩
