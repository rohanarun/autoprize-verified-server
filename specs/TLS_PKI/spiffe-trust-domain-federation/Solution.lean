-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #726)

import Spec
open Autoprize

theorem find_none_of_forall (fed : List (Nat × Nat)) (peer : Nat)
    (h : ∀ p, p ∈ fed → p.1 ≠ peer) :
    fed.find? (fun p => p.1 == peer) = none := by
  induction fed with
  | nil => rfl
  | cons a t ih =>
    have ha' : a.1 ≠ peer := h a (by simp)
    have ha : (a.1 == peer) = false := by
      first
        | simp [ha']
        | exact beq_false_of_ne ha'
        | grind
    have ht : ∀ p, p ∈ t → p.1 ≠ peer := fun p hp => h p (by simp [hp])
    have iht := ih ht
    first
      | (rw [List.find?_cons, ha]; exact iht)
      | simp [List.find?, ha, iht]
      | grind [List.find?]

theorem resolve_local (ltd lb : Nat) (fed : List (Nat × Nat)) :
    resolveBundle ltd lb fed ltd = some lb := by
  first
    | simp [resolveBundle]
    | (unfold resolveBundle; simp)
    | grind [resolveBundle]

theorem resolve_unfed (ltd lb peer : Nat) (fed : List (Nat × Nat))
    (hne : peer ≠ ltd) (h : ∀ p, p ∈ fed → p.1 ≠ peer) :
    resolveBundle ltd lb fed peer = none := by
  have hf := find_none_of_forall fed peer h
  have hb : (peer == ltd) = false := by
    first
      | simp [hne]
      | exact beq_false_of_ne hne
      | grind
  first
    | simp [resolveBundle, hb, hf]
    | (unfold resolveBundle; rw [hb]; simp [hf])
    | (unfold resolveBundle; simp [hne, hf])
    | grind [resolveBundle]

theorem resolve_local_after_add (ltd lb d b : Nat) (fed : List (Nat × Nat)) :
    resolveBundle ltd lb ((d, b) :: fed) ltd = some lb :=
  resolve_local ltd lb ((d, b) :: fed)

theorem solution : Statement :=
  ⟨fun ltd lb fed => resolve_local ltd lb fed,
   fun ltd lb peer fed hne h => resolve_unfed ltd lb peer fed hne h,
   fun ltd lb d b fed => resolve_local_after_add ltd lb d b fed⟩
