-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1088)

import Spec

theorem solution : Autoprize.Statement := by
  intro activeKey oldKey cutoverTs now
  refine ⟨?_, ?_, ?_⟩
  · simp [Autoprize.verifyAllLayers, Autoprize.verifyKey]
  · intro h
    simp [Autoprize.verifyAllLayers, Autoprize.verifyKey, h]
  · intro hle hne
    have hlt : ¬ (now < cutoverTs) := Nat.not_lt.mpr hle
    have hna : decide (oldKey = activeKey) = false := decide_eq_false_iff_not.mpr hne
    have hlt' : decide (now < cutoverTs) = false := decide_eq_false_iff_not.mpr hlt
    refine ⟨?_, ?_, ?_⟩ <;>
      simp [Autoprize.verifyAllLayers, Autoprize.verifyKey, hlt', hna]
