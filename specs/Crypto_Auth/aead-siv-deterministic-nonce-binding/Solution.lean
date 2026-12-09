-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #936)

import Spec

theorem solution : Autoprize.Statement := by
  intro S aad1 aad2 pt1 pt2
  refine ⟨?_, ?_, ?_⟩
  · intro h
    unfold Autoprize.sivEncrypt at h
    exact S.s2v_inj aad1 pt1 aad2 pt2 h
  · unfold Autoprize.sivDecrypt Autoprize.sivEncrypt
    rw [S.ctr_inv]
    simp
  · intro hne
    unfold Autoprize.sivDecrypt Autoprize.sivEncrypt
    rw [S.ctr_inv]
    by_cases h : S.s2v aad2 pt1 = S.s2v aad1 pt1
    · exact absurd (S.s2v_inj aad2 pt1 aad1 pt1 h).1 (Ne.symm hne)
    · rw [if_neg h]
