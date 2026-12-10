-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1371)

import Spec
open Autoprize

theorem digit_div (q r b : Nat) (hr : r < b) : (q * b + r) / b = q := by
  have hb : 0 < b := by omega
  first
  | (rw [Nat.add_comm, Nat.add_mul_div_right _ _ hb, Nat.div_eq_of_lt hr, Nat.zero_add])
  | simp [Nat.add_comm, Nat.add_mul_div_right _ _ hb, Nat.div_eq_of_lt hr]
  | grind

theorem digit_mod (q r b : Nat) (hr : r < b) : (q * b + r) % b = r := by
  first
  | (rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hr])
  | simp [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hr]
  | grind

theorem digit_eq (q1 q2 r1 r2 b : Nat) (h1 : r1 < b) (h2 : r2 < b)
    (h : q1 * b + r1 = q2 * b + r2) : q1 = q2 ∧ r1 = r2 := by
  constructor
  · calc q1 = (q1 * b + r1) / b := (digit_div q1 r1 b h1).symm
      _ = (q2 * b + r2) / b := by rw [h]
      _ = q2 := digit_div q2 r2 b h2
  · calc r1 = (q1 * b + r1) % b := (digit_mod q1 r1 b h1).symm
      _ = (q2 * b + r2) % b := by rw [h]
      _ = r2 := digit_mod q2 r2 b h2

theorem solution : Statement := by
  intro e1 e2 a1 a2 c1 c2 ha1 ha2 hc1 hc2 h
  unfold PAes128Ccm3TagInput at h
  obtain ⟨hq, hc⟩ := digit_eq (e1 * 13 + a1) (e2 * 13 + a2) c1 c2 17 hc1 hc2 h
  obtain ⟨he, ha⟩ := digit_eq e1 e2 a1 a2 13 ha1 ha2 hq
  exact ⟨he, ha, hc⟩
