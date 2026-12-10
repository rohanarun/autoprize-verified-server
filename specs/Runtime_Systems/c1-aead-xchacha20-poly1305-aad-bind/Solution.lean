-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1561)

import Spec
open Autoprize

theorem digit_eq (x1 x2 c1 c2 b : Nat) (h1 : c1 < b) (h2 : c2 < b)
    (h : x1 * b + c1 = x2 * b + c2) : x1 = x2 ∧ c1 = c2 := by
  have hx : x1 = x2 := by
    rcases Nat.lt_trichotomy x1 x2 with hl | he | hg
    · have hm : (x1 + 1) * b ≤ x2 * b := Nat.mul_le_mul (Nat.succ_le_of_lt hl) (Nat.le_refl b)
      rw [Nat.add_mul, Nat.one_mul] at hm
      omega
    · exact he
    · have hm : (x2 + 1) * b ≤ x1 * b := Nat.mul_le_mul (Nat.succ_le_of_lt hg) (Nat.le_refl b)
      rw [Nat.add_mul, Nat.one_mul] at hm
      omega
  subst hx
  exact ⟨rfl, by omega⟩

theorem solution : Statement := by
  intro e1 e2 a1 a2 c1 c2 ha1 ha2 hc1 hc2 h
  unfold PXchacha20Poly13053TagInput at h
  obtain ⟨hx, hc⟩ := digit_eq _ _ _ _ 17 hc1 hc2 h
  obtain ⟨he, ha⟩ := digit_eq _ _ _ _ 25 ha1 ha2 hx
  exact ⟨he, ha, hc⟩
