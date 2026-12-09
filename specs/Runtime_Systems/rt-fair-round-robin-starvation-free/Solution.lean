-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #481)

import Spec

theorem solution : Autoprize.Statement := by
  intro n cur t hn hcur ht
  unfold Autoprize.scheduledAt
  rcases Nat.lt_or_ge t cur with hlt | hge
  · refine ⟨n + t - cur, by omega, ?_⟩
    have heq : cur + (n + t - cur) = n + t := by omega
    rw [heq, Nat.add_mod_left]
    exact Nat.mod_eq_of_lt ht
  · refine ⟨t - cur, by omega, ?_⟩
    have heq : cur + (t - cur) = t := by omega
    rw [heq]
    exact Nat.mod_eq_of_lt ht
