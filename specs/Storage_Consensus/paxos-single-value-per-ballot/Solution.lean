-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #435)

import Spec
open Autoprize

theorem round_eq_of_ballot_eq (n r1 r2 p1 p2 : Nat)
    (h1 : p1 < n) (h2 : p2 < n) (h : r1 * n + p1 = r2 * n + p2) : r1 = r2 := by
  rcases Nat.lt_trichotomy r1 r2 with hlt | heq | hgt
  · have hle : (r1 + 1) * n ≤ r2 * n := Nat.mul_le_mul (Nat.succ_le_of_lt hlt) (Nat.le_refl n)
    rw [Nat.add_mul, Nat.one_mul] at hle
    omega
  · exact heq
  · have hle : (r2 + 1) * n ≤ r1 * n := Nat.mul_le_mul (Nat.succ_le_of_lt hgt) (Nat.le_refl n)
    rw [Nat.add_mul, Nat.one_mul] at hle
    omega

theorem solution : Statement := by
  intro n r1 r2 p1 p2 h1 h2 h
  unfold ballotOf at h
  have key : r1 = r2 := round_eq_of_ballot_eq n r1 r2 p1 p2 h1 h2 h
  subst key
  exact ⟨by omega, rfl⟩
