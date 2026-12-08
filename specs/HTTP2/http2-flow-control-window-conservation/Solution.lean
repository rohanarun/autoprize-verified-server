-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #306)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro initWin s h
  induction h with
  | base h => exact ⟨h, h, by simp, by simp⟩
  | step _ hs ih =>
    obtain ⟨h1, h2, h3, h4⟩ := ih
    cases hs with
    | sendData n a b =>
      dsimp only
      exact ⟨by omega, by omega, by omega, by omega⟩
    | updateConn inc _ hle =>
      dsimp only
      exact ⟨hle, h2, by omega, h4⟩
    | updateStream inc _ hle =>
      dsimp only
      exact ⟨h1, hle, h3, by omega⟩
