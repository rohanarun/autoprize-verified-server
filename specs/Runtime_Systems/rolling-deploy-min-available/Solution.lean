-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: thijsmissiaen (proof #162)

import Spec

open Autoprize

theorem solution : Autoprize.Statement := by
  intro desired maxUnavail s hReach
  induction hReach with
  | init =>
    simp
  | step _ hStep ih =>
    cases hStep with
    | bringUpNew =>
      dsimp at *
      omega
    | drainOld _ hAvail =>
      exact hAvail
