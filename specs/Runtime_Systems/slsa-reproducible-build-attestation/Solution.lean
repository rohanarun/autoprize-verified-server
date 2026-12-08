-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #172)

import Spec

theorem solution : Autoprize.Statement := by
  intro H hInj x y hEq
  cases x with
  | mk sx lx fx =>
    cases y with
    | mk sy ly fy =>
      simp [Autoprize.buildDigest] at hEq
      have h1 := hInj _ _ _ _ hEq
      have h2 := hInj _ _ _ _ h1.1
      simp [h1.2, h2.1, h2.2]

#print axioms solution
