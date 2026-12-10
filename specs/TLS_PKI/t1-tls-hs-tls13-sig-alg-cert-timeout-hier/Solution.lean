-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1856)

import Spec
open Autoprize

theorem childBudget_le_sub (parent elapsed cap : Nat) :
    PTls13SigAlgCert8ChildBudget parent elapsed cap ≤ parent - elapsed := by
  unfold PTls13SigAlgCert8ChildBudget
  exact Nat.min_le_left _ _

theorem childBudget_le_parent (parent elapsed cap : Nat) :
    PTls13SigAlgCert8ChildBudget parent elapsed cap ≤ parent :=
  Nat.le_trans (childBudget_le_sub parent elapsed cap) (Nat.sub_le parent elapsed)

theorem childBudget_le_cap (parent elapsed cap : Nat) :
    PTls13SigAlgCert8ChildBudget parent elapsed cap ≤ cap := by
  unfold PTls13SigAlgCert8ChildBudget
  exact Nat.min_le_right _ _

theorem solution : Statement := by
  intro parent elapsed cap
  exact ⟨childBudget_le_parent parent elapsed cap, childBudget_le_cap parent elapsed cap⟩
