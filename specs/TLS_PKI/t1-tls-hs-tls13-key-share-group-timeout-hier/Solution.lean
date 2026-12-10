-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2050)

import Spec
open Autoprize

theorem child_le_parent (parent elapsed cap : Nat) :
    PTls13KeyShareGroup8ChildBudget parent elapsed cap ≤ parent := by
  unfold PTls13KeyShareGroup8ChildBudget
  first
    | omega
    | (simp only [Nat.min_def]; split <;> omega)

theorem child_le_cap (parent elapsed cap : Nat) :
    PTls13KeyShareGroup8ChildBudget parent elapsed cap ≤ cap := by
  unfold PTls13KeyShareGroup8ChildBudget
  first
    | omega
    | (simp only [Nat.min_def]; split <;> omega)

theorem solution : Statement := by
  intro parent elapsed cap
  exact ⟨child_le_parent parent elapsed cap, child_le_cap parent elapsed cap⟩
