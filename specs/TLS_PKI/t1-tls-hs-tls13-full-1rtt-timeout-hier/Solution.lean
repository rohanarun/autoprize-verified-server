-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1821)

import Spec
open Autoprize

theorem child_le_parent (parent elapsed cap : Nat) :
    PTls13Full1rtt8ChildBudget parent elapsed cap ≤ parent := by
  unfold PTls13Full1rtt8ChildBudget
  exact Nat.le_trans (Nat.min_le_left _ _) (Nat.sub_le _ _)

theorem child_le_cap (parent elapsed cap : Nat) :
    PTls13Full1rtt8ChildBudget parent elapsed cap ≤ cap := by
  unfold PTls13Full1rtt8ChildBudget
  exact Nat.min_le_right _ _

theorem solution : Statement := by
  intro parent elapsed cap
  exact ⟨child_le_parent parent elapsed cap, child_le_cap parent elapsed cap⟩
