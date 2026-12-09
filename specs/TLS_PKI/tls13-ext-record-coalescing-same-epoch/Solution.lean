-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1202)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro msgs
  induction msgs with
  | nil => simp [coalesceByEpoch, flattenGroups]
  | cons m rest ih =>
    obtain ⟨ih1, ih2⟩ := ih
    rcases m with ⟨me, mb⟩
    rcases hc : coalesceByEpoch rest with _ | ⟨⟨e, bs⟩, groups⟩
    · rw [hc] at ih1
      simp only [flattenGroups] at ih1
      subst ih1
      simp only [coalesceByEpoch, hc]
      refine ⟨rfl, ?_⟩
      intro g hg
      simp at hg
      subst hg
      simp
    · rw [hc] at ih1 ih2
      simp only [coalesceByEpoch, hc]
      by_cases he : me = e
      · subst he
        rw [if_pos (by simp)]
        refine ⟨?_, ?_⟩
        · rw [← ih1]
          simp [flattenGroups]
        · intro g hg
          rcases List.mem_cons.mp hg with rfl | hg
          · simp
          · exact ih2 g (List.mem_cons_of_mem _ hg)
      · rw [if_neg (by simp [he])]
        refine ⟨?_, ?_⟩
        · rw [← ih1]
          simp [flattenGroups]
        · intro g hg
          rcases List.mem_cons.mp hg with rfl | hg
          · simp
          · exact ih2 g hg
