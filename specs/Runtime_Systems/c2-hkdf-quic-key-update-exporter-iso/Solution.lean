-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1706)

import Spec
open Autoprize

theorem tag_lt_of_lt (c1 c2 k1 k2 : Nat) (hk1 : k1 ≤ 256) (h : c1 < c2) :
    c1 * 257 + k1 < c2 * 257 + k2 := by
  have h1 : c1 + 1 ≤ c2 := h
  have h2 : (c1 + 1) * 257 ≤ c2 * 257 := Nat.mul_le_mul h1 (Nat.le_refl 257)
  rw [Nat.add_mul] at h2
  omega

theorem solution : Statement := by
  intro c1 c2 k1 k2 hk1 hk2 h
  unfold PQuicKeyUpdate6ExportTag at h
  have hc : c1 = c2 := by
    rcases Nat.lt_trichotomy c1 c2 with hlt | heq | hgt
    · have h3 := tag_lt_of_lt c1 c2 k1 k2 hk1 hlt
      omega
    · exact heq
    · have h3 := tag_lt_of_lt c2 c1 k2 k1 hk2 hgt
      omega
  subst hc
  exact ⟨rfl, by omega⟩
