-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: thijsmissiaen (proof #161)

import Spec

theorem solution : Autoprize.Statement := by
  intro a b h
  induction h with
  | refl c => exact Nat.le_refl c
  | step hstep _ ih =>
    cases hstep with
    | inc delta => exact Nat.le_trans (Nat.le_add_right _ delta) ih
