-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1813)

import Spec
open Autoprize

theorem step_le (s : Nat) (hs : s ≤ 6) : PTls13EchGrease3Step s ≤ 6 := by
  unfold PTls13EchGrease3Step
  split <;> omega

theorem step_succ_min (s n : Nat) (hs : s ≤ 6) :
    min (PTls13EchGrease3Step s + n) 6 = min (s + (n + 1)) 6 := by
  unfold PTls13EchGrease3Step
  split <;> omega

theorem run_eq : ∀ n s : Nat, s ≤ 6 → PTls13EchGrease3Run n s = min (s + n) 6 := by
  intro n
  induction n with
  | zero =>
    intro s hs
    show s = min (s + 0) 6
    omega
  | succ n ih =>
    intro s hs
    show PTls13EchGrease3Run n (PTls13EchGrease3Step s) = min (s + (n + 1)) 6
    rw [ih _ (step_le s hs)]
    exact step_succ_min s n hs

theorem solution : Statement := run_eq
