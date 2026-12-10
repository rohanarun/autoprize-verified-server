-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2099)

import Spec
open Autoprize

theorem tenant_decide_false (c o : Nat) (h : c ≠ o) : decide (c = o) = false := by
  simp [h]

theorem solution : Statement := by
  intro c o a h
  unfold PX509EkuClient9TenantOk
  rw [tenant_decide_false c o h]
  simp
