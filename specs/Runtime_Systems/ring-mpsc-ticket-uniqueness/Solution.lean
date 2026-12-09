-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #442)

import Spec
open Autoprize

theorem quot_le_case (cap t1 t2 : Nat)
    (hlt : t1 < t2)
    (heq : t1 % cap = t2 % cap)
    (h : t2 / cap ≤ t1 / cap) : False := by
  have e1 := Nat.mod_add_div t1 cap
  have e2 := Nat.mod_add_div t2 cap
  have hm : cap * (t2 / cap) ≤ cap * (t1 / cap) := Nat.mul_le_mul (Nat.le_refl cap) h
  generalize cap * (t1 / cap) = A at *
  generalize cap * (t2 / cap) = B at *
  generalize t1 % cap = r1 at *
  generalize t2 % cap = r2 at *
  omega

theorem quot_gt_case (cap t1 t2 : Nat)
    (hd : t2 - t1 < cap)
    (heq : t1 % cap = t2 % cap)
    (h : t1 / cap + 1 ≤ t2 / cap) : False := by
  have e1 := Nat.mod_add_div t1 cap
  have e2 := Nat.mod_add_div t2 cap
  have hm : cap * (t1 / cap + 1) ≤ cap * (t2 / cap) := Nat.mul_le_mul (Nat.le_refl cap) h
  rw [Nat.mul_add, Nat.mul_one] at hm
  generalize cap * (t1 / cap) = A at *
  generalize cap * (t2 / cap) = B at *
  generalize t1 % cap = r1 at *
  generalize t2 % cap = r2 at *
  omega

theorem solution : Statement := by
  intro cap t1 t2 _hcap hlt hd heq
  by_cases h : t2 / cap ≤ t1 / cap
  · exact quot_le_case cap t1 t2 hlt heq h
  · exact quot_gt_case cap t1 t2 hd heq (by omega)
