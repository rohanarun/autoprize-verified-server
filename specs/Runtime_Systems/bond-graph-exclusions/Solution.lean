-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #22)

import Spec

namespace Autoprize

private theorem bondAdj_symm {bonds : List Bond} {u v : Nat}
    (h : BondAdj bonds u v) : BondAdj bonds v u :=
  h.elim Or.inr Or.inl

private theorem withinDist_mono (bonds : List Bond) (d₁ d₂ u v : Nat)
    (hle : d₁ ≤ d₂) (h : WithinDist bonds d₁ u v) : WithinDist bonds d₂ u v := by
  induction h generalizing d₂ with
  | refl _ u => exact WithinDist.refl d₂ u
  | step d u w v hadj _ ih =>
    cases d₂ with
    | zero => exact absurd hle (Nat.not_succ_le_zero d)
    | succ d₂' =>
      exact WithinDist.step d₂' u w v hadj (ih d₂' (Nat.le_of_succ_le_succ hle))

private theorem withinDist_trans (bonds : List Bond) (d₁ d₂ u w v : Nat)
    (h1 : WithinDist bonds d₁ u w) (h2 : WithinDist bonds d₂ w v) :
    WithinDist bonds (d₁ + d₂) u v := by
  induction h1 with
  | refl d₁ u =>
    exact withinDist_mono bonds d₂ (d₁ + d₂) u v (Nat.le_add_left d₂ d₁) h2
  | step d₁ u x w hadj _ ih =>
    rw [Nat.succ_add]
    exact WithinDist.step (d₁ + d₂) u x v hadj (ih h2)

private theorem withinDist_symm (bonds : List Bond) (d u v : Nat)
    (h : WithinDist bonds d u v) : WithinDist bonds d v u := by
  induction h with
  | refl d u => exact WithinDist.refl d u
  | step d u w v hadj _ ih =>
    exact withinDist_trans bonds d 1 v w u ih
      (WithinDist.step 0 w u u (bondAdj_symm hadj) (WithinDist.refl 0 u))

end Autoprize

theorem solution : Autoprize.Statement :=
  ⟨Autoprize.withinDist_mono, Autoprize.withinDist_symm, Autoprize.withinDist_trans⟩
