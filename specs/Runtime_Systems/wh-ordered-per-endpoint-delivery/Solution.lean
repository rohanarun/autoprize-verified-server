-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1211)

import Spec
open Autoprize

theorem inv : ∀ (seqs : List Nat) (s : OrderedWh), s.delivered = List.range s.nextSeq →
    (seqs.foldl stepOrderedWh s).delivered = List.range (seqs.foldl stepOrderedWh s).nextSeq := by
  intro seqs
  induction seqs with
  | nil => intro s h; exact h
  | cons q qs ih =>
    intro s h
    simp only [List.foldl_cons]
    apply ih
    unfold stepOrderedWh
    split
    · rename_i hq
      dsimp only
      rw [h, List.range_succ, hq]
    · exact h

theorem si : ∀ n s, strictlyInc (List.range' s n) := by
  intro n
  induction n with
  | zero => intro s; simp [List.range', strictlyInc]
  | succ n ih =>
    intro s
    cases n with
    | zero => simp [List.range', strictlyInc]
    | succ n =>
      have := ih (s + 1)
      simp only [List.range'] at this ⊢
      exact ⟨by omega, this⟩

theorem al (b : Nat) : ∀ k s, s + k ≤ b → allLt b (List.range' s k) := by
  intro k
  induction k with
  | zero => intro s _; simp [List.range', allLt]
  | succ k ih =>
    intro s h
    simp only [List.range']
    exact ⟨by omega, ih (s + 1) (by omega)⟩

theorem solution : Autoprize.Statement := by
  intro seqs
  have h := inv seqs ⟨0, []⟩ rfl
  simp only [runOrderedWh]
  rw [h, List.range_eq_range']
  exact ⟨List.length_range' .., si _ _, al _ _ _ (by omega)⟩
