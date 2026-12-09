-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #819)

import Spec
open Autoprize

theorem two_pow_ge_one (n : Nat) : 1 ≤ 2 ^ n := by
  induction n with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ]; omega

theorem le_eff (s : PtoState) : s.basePto ≤ effectivePto s := by
  unfold effectivePto
  have h := two_pow_ge_one s.ptoCount
  calc s.basePto = s.basePto * 1 := (Nat.mul_one _).symm
    _ ≤ s.basePto * 2 ^ s.ptoCount := Nat.mul_le_mul_left _ h

theorem step_base {s1 s2 : PtoState} (h : PtoStep s1 s2) : s2.basePto = s1.basePto := by
  cases h <;> rfl

theorem reach_base {s0 s1 : PtoState} (h : PtoReach s0 s1) : s1.basePto = s0.basePto := by
  induction h with
  | refl s => rfl
  | step hs _ ih => exact ih.trans (step_base hs)

theorem eff_timeout (s : PtoState) :
    effectivePto { s with ptoCount := s.ptoCount + 1 } = 2 * effectivePto s := by
  show s.basePto * 2 ^ (s.ptoCount + 1) = 2 * (s.basePto * 2 ^ s.ptoCount)
  rw [Nat.pow_succ, ← Nat.mul_assoc]
  exact Nat.mul_comm _ 2

theorem eff_ack (s : PtoState) : effectivePto { s with ptoCount := 0 } = s.basePto := by
  show s.basePto * 2 ^ 0 = s.basePto
  simp

theorem solution : Statement := by
  refine ⟨?_, eff_timeout, eff_ack⟩
  intro s0 s1 h
  have hb := reach_base h
  refine ⟨hb, ?_⟩
  rw [← hb]
  exact le_eff s1
