-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #463)

import Spec

private theorem backoff_bounds : ∀ n : Nat,
    1000 ≤ Autoprize.dtlsBackoff n ∧ Autoprize.dtlsBackoff n ≤ 60000
  | 0 => by simp [Autoprize.dtlsBackoff]
  | n + 1 => by
    have ih := backoff_bounds n
    simp only [Autoprize.dtlsBackoff]
    omega

theorem solution : Autoprize.Statement := by
  intro n
  have h1 := backoff_bounds n
  have h2 : Autoprize.dtlsBackoff n ≤ Autoprize.dtlsBackoff (n + 1) := by
    simp only [Autoprize.dtlsBackoff]
    omega
  exact ⟨h1.1, h1.2, h2⟩
