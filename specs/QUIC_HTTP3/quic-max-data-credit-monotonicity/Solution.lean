-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #263)

import Spec
open Autoprize

theorem step_preserves (initMax : Nat) (s s' : MaxDataState)
    (h : Step s s') (ih : initMax ≤ s.maxData ∧ s.totalSent ≤ s.maxData) :
    initMax ≤ s'.maxData ∧ s'.totalSent ≤ s'.maxData := by
  cases h with
  | recvMaxData a =>
    show initMax ≤ max s.maxData a ∧ s.totalSent ≤ max s.maxData a
    have h1 : s.maxData ≤ max s.maxData a := Nat.le_max_left _ _
    exact ⟨Nat.le_trans ih.1 h1, Nat.le_trans ih.2 h1⟩
  | sendStreamBytes n hle =>
    show initMax ≤ s.maxData ∧ s.totalSent + n ≤ s.maxData
    exact ⟨ih.1, hle⟩

theorem solution : Statement := by
  intro initMax s h
  induction h with
  | base => exact ⟨Nat.le_refl _, Nat.zero_le _⟩
  | step _ hs ih => exact step_preserves initMax _ _ hs ih
