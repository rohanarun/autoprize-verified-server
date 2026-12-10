-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1915)

import Spec
open Autoprize

theorem run_zero (s : Nat) : PTls13SigAlgCert3Run 0 s = s := rfl

theorem run_succ (k s : Nat) :
    PTls13SigAlgCert3Run (k + 1) s = PTls13SigAlgCert3Run k (PTls13SigAlgCert3Step s) := rfl

theorem step_lt (s : Nat) (h : s < 7) : PTls13SigAlgCert3Step s = s + 1 := by
  unfold PTls13SigAlgCert3Step
  rw [if_pos h]

theorem step_ge (s : Nat) (h : ¬ s < 7) : PTls13SigAlgCert3Step s = 7 := by
  unfold PTls13SigAlgCert3Step
  rw [if_neg h]

theorem run_closed : ∀ n s : Nat, s ≤ 7 → PTls13SigAlgCert3Run n s = min (s + n) 7 := by
  intro n
  induction n with
  | zero =>
    intro s hs
    rw [run_zero]
    omega
  | succ k ih =>
    intro s hs
    rw [run_succ]
    by_cases h : s < 7
    · rw [step_lt s h, ih (s + 1) (by omega)]
      omega
    · rw [step_ge s h, ih 7 (by omega)]
      omega

theorem solution : Statement := run_closed
