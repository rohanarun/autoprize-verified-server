-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #757)

import Spec
open Autoprize

theorem goaway_aux : ∀ (ids : List Nat) (c : Nat),
    ∃ res, ids.foldl applyGoAway (some c) = some res ∧
      res <= c ∧ (∀ x, x ∈ ids → res <= x) := by
  intro ids
  induction ids with
  | nil => intro c; exact ⟨c, rfl, Nat.le_refl c, by simp⟩
  | cons a rest ih =>
    intro c
    obtain ⟨res, h1, h2, h3⟩ := ih (Nat.min c a)
    have hm1 : Nat.min c a ≤ c := by
      show (if c ≤ a then c else a) ≤ c
      split <;> omega
    have hm2 : Nat.min c a ≤ a := by
      show (if c ≤ a then c else a) ≤ a
      split <;> omega
    refine ⟨res, ?_, by omega, ?_⟩
    · show rest.foldl applyGoAway (applyGoAway (some c) a) = some res
      exact h1
    · intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with hx | hx
      · subst hx; omega
      · exact h3 x hx

theorem solution : Statement := by
  intro init ids
  exact goaway_aux ids init
