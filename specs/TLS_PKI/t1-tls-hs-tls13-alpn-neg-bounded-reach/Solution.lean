-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2070)

import Spec
open Autoprize

theorem step_le (s : Nat) : PTls13AlpnNeg3Step s ≤ 5 := by
  unfold PTls13AlpnNeg3Step
  split <;> omega

theorem step_eq (s : Nat) (n : Nat) (hs : s ≤ 5) :
    min (PTls13AlpnNeg3Step s + n) 5 = min (s + (n + 1)) 5 := by
  unfold PTls13AlpnNeg3Step
  split <;> omega

theorem run_eq : ∀ n s : Nat, s ≤ 5 → PTls13AlpnNeg3Run n s = min (s + n) 5 := by
  intro n
  induction n with
  | zero =>
    intro s hs
    simp only [PTls13AlpnNeg3Run]
    omega
  | succ n ih =>
    intro s hs
    simp only [PTls13AlpnNeg3Run]
    rw [ih _ (step_le s)]
    exact step_eq s n hs

theorem solution : Statement := by
  unfold Statement
  exact run_eq
