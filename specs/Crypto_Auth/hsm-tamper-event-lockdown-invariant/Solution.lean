-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #802)

import Spec
open Autoprize

theorem step_pres (c : Nat) (d1 d2 : HsmDevice)
    (hp : d1.tampered = true ∧ d1.volatileSlots = [] ∧ d1.cryptoOps = c)
    (hs : DeviceStep d1 d2) :
    d2.tampered = true ∧ d2.volatileSlots = [] ∧ d2.cryptoOps = c := by
  cases hs <;> simp_all

theorem reach_pres (c : Nat) (init d : HsmDevice)
    (hi : init.tampered = true ∧ init.volatileSlots = [] ∧ init.cryptoOps = c)
    (hr : DeviceReach init d) :
    d.tampered = true ∧ d.volatileSlots = [] ∧ d.cryptoOps = c := by
  induction hr with
  | start => exact hi
  | step _ hs ih => exact step_pres c _ _ ih hs

theorem solution : Statement := by
  intro d0 d1 d2 h1 hr
  have hi : d1.tampered = true ∧ d1.volatileSlots = [] ∧ d1.cryptoOps = d0.cryptoOps := by
    rw [h1]
    exact ⟨rfl, rfl, rfl⟩
  exact reach_pres d0.cryptoOps d1 d2 hi hr
