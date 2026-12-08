-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #296)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro s h
  induction h with
  | base => intro hp; simp at hp
  | step _ hs ih =>
    cases hs with
    | sendCH hp => intro h1; simp at h1
    | recvSH13 sent hp => intro _ _; rfl
    | recvSHDowngrade v sent hp hv => cases sent <;> simp
    | abortAny hp => intro h1; simp at h1
