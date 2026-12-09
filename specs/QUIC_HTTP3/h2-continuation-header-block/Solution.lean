-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #767)

import Spec
open Autoprize

theorem data_rejected (s sid : Nat) :
    stepH2Frame (some s) sid H2FrameKind.dataFrame = none := by
  rfl

theorem cont_other_rejected (s sid : Nat) (eh : Bool) (h : sid ≠ s) :
    stepH2Frame (some s) sid (H2FrameKind.contFrame eh) = none := by
  have hb : (sid == s) = false := by
    simp [h]
  simp [stepH2Frame, hb]

theorem cont_end_clears (s : Nat) :
    stepH2Frame (some s) s (H2FrameKind.contFrame true) = some none := by
  simp [stepH2Frame]

theorem cont_idle_rejected (sid : Nat) (eh : Bool) :
    stepH2Frame none sid (H2FrameKind.contFrame eh) = none := by
  rfl

theorem solution : Statement :=
  ⟨data_rejected, cont_other_rejected, cont_end_clears, cont_idle_rejected⟩
