-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #747)

import Spec
open Autoprize

namespace Autoprize

theorem better_mem (a b : ReadyStream) :
    betterStream a b = a ∨ betterStream a b = b := by
  unfold betterStream
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

theorem better_le_left (a b : ReadyStream) :
    (betterStream a b).urgency ≤ a.urgency := by
  unfold betterStream
  split <;> omega

theorem better_le_right (a b : ReadyStream) :
    (betterStream a b).urgency ≤ b.urgency := by
  unfold betterStream
  split <;> omega

theorem fold_spec : ∀ (ss : List ReadyStream) (s : ReadyStream),
    ss.foldl betterStream s ∈ s :: ss ∧
    ∀ x, x ∈ s :: ss → (ss.foldl betterStream s).urgency ≤ x.urgency
  | [], s => by simp
  | a :: t, s => by
    obtain ⟨hm, hl⟩ := fold_spec t (betterStream s a)
    simp only [List.foldl_cons]
    refine ⟨?_, ?_⟩
    · rcases List.mem_cons.mp hm with h | h
      · rcases better_mem s a with h2 | h2 <;> rw [h, h2] <;> simp
      · simp [h]
    · intro x hx
      have h1 := hl (betterStream s a) (by simp)
      rcases List.mem_cons.mp hx with h | h
      · rw [h]
        have := better_le_left s a
        omega
      · rcases List.mem_cons.mp h with h' | h'
        · rw [h']
          have := better_le_right s a
          omega
        · exact hl x (List.mem_cons_of_mem _ h')

end Autoprize

theorem solution : Statement := by
  intro s ss
  unfold pickNext
  exact fold_spec ss s
