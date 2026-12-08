-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #286)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro maxSeq s h
  induction h with
  | base => simp
  | step _ hs ih =>
    obtain ⟨h1, h2⟩ := ih
    cases hs with
    | sendRecord hlt =>
      dsimp only
      refine ⟨?_, ?_⟩
      · intro p hp
        rcases List.mem_cons.mp hp with rfl | hp
        · unfold lexLt; dsimp only; omega
        · have := h1 p hp
          unfold lexLt at this ⊢
          dsimp only at this ⊢
          omega
      · refine List.nodup_cons.mpr ⟨?_, h2⟩
        intro hm
        have := h1 _ hm
        unfold lexLt at this
        dsimp only at this
        omega
    | keyUpdate =>
      dsimp only
      refine ⟨?_, h2⟩
      intro p hp
      have := h1 p hp
      unfold lexLt at this ⊢
      dsimp only at this ⊢
      omega
