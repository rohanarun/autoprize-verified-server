-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2009)

import Spec
open Autoprize

theorem step_lt (s : Nat) (h : s < 8) : PTls130rttEarly3Step s = s + 1 := by
  unfold PTls130rttEarly3Step
  exact if_pos h

theorem step_ge (s : Nat) (h : ¬ s < 8) : PTls130rttEarly3Step s = 8 := by
  unfold PTls130rttEarly3Step
  exact if_neg h

theorem run_zero (s : Nat) : PTls130rttEarly3Run 0 s = s := rfl

theorem run_succ (k s : Nat) :
    PTls130rttEarly3Run (k + 1) s = PTls130rttEarly3Run k (PTls130rttEarly3Step s) := rfl

theorem run_closed : ∀ n s : Nat, s ≤ 8 → PTls130rttEarly3Run n s = min (s + n) 8 := by
  intro n
  induction n with
  | zero =>
    intro s hs
    rw [run_zero]
    omega
  | succ k ih =>
    intro s hs
    rw [run_succ]
    by_cases h : s < 8
    · rw [step_lt s h, ih (s + 1) (by omega)]
      omega
    · rw [step_ge s h, ih 8 (by omega)]
      omega

theorem solution : Statement := by
  intro n s hs
  exact run_closed n s hs
