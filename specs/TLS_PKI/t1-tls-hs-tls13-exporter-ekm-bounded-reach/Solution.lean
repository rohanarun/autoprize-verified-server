-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2079)

import Spec
open Autoprize

theorem step_le (s : Nat) (h : s ≤ 6) : PTls13ExporterEkm3Step s ≤ 6 := by
  unfold PTls13ExporterEkm3Step
  split <;> omega

theorem step_eq (s : Nat) (h : s ≤ 6) : PTls13ExporterEkm3Step s = min (s + 1) 6 := by
  unfold PTls13ExporterEkm3Step
  split <;> omega

theorem run_eq (n : Nat) : ∀ s : Nat, s ≤ 6 → PTls13ExporterEkm3Run n s = min (s + n) 6 := by
  induction n with
  | zero =>
    intro s h
    show s = min (s + 0) 6
    omega
  | succ k ih =>
    intro s h
    show PTls13ExporterEkm3Run k (PTls13ExporterEkm3Step s) = min (s + (k + 1)) 6
    rw [ih _ (step_le s h), step_eq s h]
    omega

theorem solution : Statement := by
  intro n s h
  exact run_eq n s h
