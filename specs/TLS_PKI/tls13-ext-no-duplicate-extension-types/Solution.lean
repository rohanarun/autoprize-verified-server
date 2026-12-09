-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #653)

import Spec
open Autoprize

theorem contains_false_iff (x : Nat) (xs : List Nat) :
    xs.contains x = false ↔ x ∉ xs := by
  first
  | simp
  | grind
  | (constructor
     · intro h hm
       have h2 : xs.contains x = true := List.contains_iff_mem.mpr hm
       rw [h] at h2
       contradiction
     · intro h
       cases hc : xs.contains x with
       | false => rfl
       | true => exact absurd (List.contains_iff_mem.mp hc) h)

theorem not_contains_true_iff (x : Nat) (xs : List Nat) :
    (!(xs.contains x)) = true ↔ x ∉ xs := by
  rw [← contains_false_iff x xs]
  cases xs.contains x <;> decide

theorem and_true_iff' (a b : Bool) :
    (a && b) = true ↔ (a = true ∧ b = true) := by
  cases a <;> cases b <;> decide

theorem noDupNat_iff : ∀ l : List Nat, noDupNat l = true ↔ noDupNatProp l
  | [] => by simp [noDupNat, noDupNatProp]
  | x :: xs => by
    have ih := noDupNat_iff xs
    have hn := not_contains_true_iff x xs
    show ((!(xs.contains x)) && noDupNat xs) = true ↔ (x ∉ xs ∧ noDupNatProp xs)
    rw [and_true_iff', hn, ih]

theorem solution : Statement := by
  intro exts
  unfold hasNoDupExtTypes
  exact noDupNat_iff _
