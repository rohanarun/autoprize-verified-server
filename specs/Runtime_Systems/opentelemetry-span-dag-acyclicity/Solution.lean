-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #168)

import Spec

theorem solution : Autoprize.Statement := by
  intro edge hlt x hpath
  have path_lt : ∀ {a c : Nat}, Autoprize.Path edge a c -> c < a := by
    intro a c hp
    induction hp with
    | single h => exact hlt _ _ h
    | cons h _ ih => exact Nat.lt_trans ih (hlt _ _ h)
  exact Nat.lt_irrefl x (path_lt hpath)
