-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #381)

import Spec
open Autoprize

namespace Autoprize

theorem fold_some (l : List Nat) : ∀ m : Nat, ∃ k,
    l.foldl updateMinRtt (some m) = some k ∧ (k = m ∨ k ∈ l) ∧ k ≤ m ∧ ∀ s ∈ l, k ≤ s := by
  induction l with
  | nil =>
    intro m
    exact ⟨m, rfl, Or.inl rfl, Nat.le_refl m, by simp⟩
  | cons a t ih =>
    intro m
    obtain ⟨k, hk, hmem, hle, hall⟩ := ih (min m a)
    refine ⟨k, ?_, ?_, ?_, ?_⟩
    · exact hk
    · rcases hmem with h | h
      · rcases Nat.le_total m a with h' | h'
        · left
          rw [h, Nat.min_eq_left h']
        · right
          rw [h, Nat.min_eq_right h']
          simp
      · right
        exact List.mem_cons_of_mem a h
    · have := Nat.min_le_left m a
      omega
    · intro s hs
      rcases List.mem_cons.mp hs with h | h
      · have := Nat.min_le_right m a
        omega
      · exact hall s h

theorem fold_cons (a : Nat) (t : List Nat) :
    foldMinRtt (a :: t) = t.foldl updateMinRtt (some a) := rfl

theorem fold_nil : foldMinRtt [] = none := rfl

end Autoprize

theorem solution : Statement := by
  constructor
  · intro samples
    cases samples with
    | nil =>
      constructor
      · intro _
        rfl
      · intro _
        exact fold_nil
    | cons a t =>
      constructor
      · intro h
        obtain ⟨k, hk, _⟩ := fold_some t a
        rw [fold_cons, hk] at h
        cases h
      · intro h
        cases h
  · intro samples m h
    cases samples with
    | nil =>
      rw [fold_nil] at h
      cases h
    | cons a t =>
      obtain ⟨k, hk, hmem, hle, hall⟩ := fold_some t a
      rw [fold_cons, hk] at h
      have e : k = m := Option.some.inj h
      rw [← e]
      constructor
      · rcases hmem with e' | e'
        · rw [e']
          simp
        · exact List.mem_cons_of_mem a e'
      · intro s hs
        rcases List.mem_cons.mp hs with e' | e'
        · omega
        · exact hall s e'
