-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #295)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro s h
  induction h with
  | base => simp
  | step _ hs ih =>
    obtain ⟨h1, h2, h3⟩ := ih
    cases hs with
    | insertEntry =>
      dsimp only
      exact ⟨h1, by omega, fun i hi => by have := h3 i hi; omega⟩
    | ackUpTo k hk1 hk2 =>
      dsimp only
      exact ⟨by omega, hk2, h3⟩
    | evictOldest hlt =>
      dsimp only
      exact ⟨by omega, h2, h3⟩
    | emitRef idx _ hi =>
      dsimp only
      refine ⟨h1, h2, ?_⟩
      intro i hm
      rcases List.mem_cons.mp hm with rfl | hm
      · exact hi
      · exact h3 i hm
