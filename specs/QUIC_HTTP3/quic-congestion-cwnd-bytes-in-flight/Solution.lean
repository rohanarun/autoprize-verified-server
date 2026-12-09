-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1174)

import Spec
open Autoprize

theorem sum_erase : ∀ (l : List Nat) (a : Nat), a ∈ l → (l.erase a).sum + a = l.sum := by
  intro l
  induction l with
  | nil => intro a h; simp at h
  | cons x xs ih =>
    intro a h
    by_cases hx : x = a
    · subst hx
      simp [List.erase_cons_head] <;> omega
    · have ha : a ∈ xs := by
        rcases List.mem_cons.mp h with e | e
        · exact absurd e.symm hx
        · exact e
      have := ih a ha
      simp [List.erase_cons, hx] <;> omega

theorem solution : Autoprize.Statement := by
  intro minCwnd initCwnd s h
  induction h with
  | base hle => exact ⟨hle, rfl⟩
  | step _ st ih =>
    obtain ⟨h1, h2⟩ := ih
    cases st with
    | sendPkt sz hc => dsimp only; simp only [List.sum_cons]; omega
    | ackPkt sz hm => dsimp only; have := sum_erase _ sz hm; omega
    | losePkt sz hm => dsimp only; have := sum_erase _ sz hm; omega
