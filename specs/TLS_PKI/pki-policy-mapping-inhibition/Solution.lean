-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #583)

import Spec
open Autoprize

namespace AutoprizeSol

theorem applyMin_le (n : Nat) (o : Option Nat) : applyMin n o ≤ n := by
  cases o with
  | none => exact Nat.le_refl n
  | some k => exact Nat.min_le_left n k

theorem decUnless_le (b : Bool) (n : Nat) : decUnless b n ≤ n := by
  unfold decUnless
  split <;> omega

theorem applyMin_zero (o : Option Nat) : applyMin 0 o = 0 := by
  cases o with
  | none => rfl
  | some k => exact Nat.le_zero.mp (Nat.min_le_left 0 k)

theorem decUnless_zero (b : Bool) : decUnless b 0 = 0 := by
  cases b <;> rfl

theorem step_le (n : Nat) (b : Bool) (o : Option Nat) :
    applyMin (decUnless b n) o ≤ n :=
  Nat.le_trans (applyMin_le _ _) (decUnless_le _ _)

theorem run_ep : ∀ (es : List PolicyExt) (c : PolicyCounters),
    (runPolicy c es).explicitPolicy ≤ c.explicitPolicy
  | [], _ => Nat.le_refl _
  | e :: es, c => by
    show (runPolicy (stepPolicy c e) es).explicitPolicy ≤ c.explicitPolicy
    exact Nat.le_trans (run_ep es (stepPolicy c e))
      (step_le c.explicitPolicy e.selfIssued e.reqExplicit)

theorem run_ia : ∀ (es : List PolicyExt) (c : PolicyCounters),
    (runPolicy c es).inhibitAnyPolicy ≤ c.inhibitAnyPolicy
  | [], _ => Nat.le_refl _
  | e :: es, c => by
    show (runPolicy (stepPolicy c e) es).inhibitAnyPolicy ≤ c.inhibitAnyPolicy
    exact Nat.le_trans (run_ia es (stepPolicy c e))
      (step_le c.inhibitAnyPolicy e.selfIssued e.inhibitAny)

theorem run_pm : ∀ (es : List PolicyExt) (c : PolicyCounters),
    (runPolicy c es).policyMapping ≤ c.policyMapping
  | [], _ => Nat.le_refl _
  | e :: es, c => by
    show (runPolicy (stepPolicy c e) es).policyMapping ≤ c.policyMapping
    exact Nat.le_trans (run_pm es (stepPolicy c e))
      (step_le c.policyMapping e.selfIssued e.inhibitMap)

theorem run_pm_zero : ∀ (es : List PolicyExt) (c : PolicyCounters),
    c.policyMapping = 0 → (runPolicy c es).policyMapping = 0
  | [], _, h => h
  | e :: es, c, h => by
    show (runPolicy (stepPolicy c e) es).policyMapping = 0
    apply run_pm_zero es (stepPolicy c e)
    show applyMin (decUnless e.selfIssued c.policyMapping) e.inhibitMap = 0
    rw [h, decUnless_zero, applyMin_zero]

end AutoprizeSol

theorem solution : Statement :=
  ⟨fun c es => ⟨AutoprizeSol.run_ep es c, AutoprizeSol.run_ia es c, AutoprizeSol.run_pm es c⟩,
   fun c es h => AutoprizeSol.run_pm_zero es c h⟩
