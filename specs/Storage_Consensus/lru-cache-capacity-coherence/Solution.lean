-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #111)

import Spec
import Init
import Std

open Autoprize

private theorem unique_sublist {xs ys : Cache} (s : xs.Sublist ys) :
    uniqueKeys ys → uniqueKeys xs := by
  induction s with
  | slnil => exact id
  | cons p _ ih =>
    rcases p with ⟨k, v⟩
    exact fun h => ih h.2
  | cons_cons p s ih =>
    rcases p with ⟨k, v⟩
    exact fun h => ⟨fun w hw => h.1 w (s.subset hw), ih h.2⟩

private theorem remove_sublist (k : Nat) (c : Cache) :
    (removeKey k c).Sublist c := by
  induction c with
  | nil => exact List.Sublist.refl []
  | cons p rest ih =>
    rcases p with ⟨a, b⟩
    by_cases h : a = k
    · simpa [removeKey, h] using ih.cons (a, b)
    · simpa [removeKey, h] using ih.cons_cons (a, b)

private theorem absent_after_remove (k v : Nat) (c : Cache) :
    (k, v) ∉ removeKey k c := by
  induction c with
  | nil => simp [removeKey]
  | cons p rest ih =>
    rcases p with ⟨a, b⟩
    by_cases h : a = k
    · simpa [removeKey, h] using ih
    · simp [removeKey, h, Ne.symm h, ih]

private theorem unique_insert (k v : Nat) {c : Cache} (h : uniqueKeys c) :
    uniqueKeys ((k, v) :: removeKey k c) :=
  ⟨fun w => absent_after_remove k w c, unique_sublist (remove_sublist k c) h⟩

private theorem shorter_on_hit {k v : Nat} {c : Cache} (hit : lookup k c = some v) :
    (removeKey k c).length < c.length := by
  induction c with
  | nil => simp [lookup] at hit
  | cons p rest ih =>
    rcases p with ⟨a, b⟩
    by_cases h : a = k
    · simpa [removeKey, h] using Nat.lt_succ_of_le (remove_sublist k rest).length_le
    · have tailHit : lookup k rest = some v := by simpa [lookup, h] using hit
      simpa [removeKey, h] using Nat.succ_lt_succ (ih tailHit)

private theorem step_invariant (cap : Nat) (c : Cache) (op : Op)
    (hc : c.length ≤ cap ∧ uniqueKeys c) :
    (applyOp cap c op).length ≤ cap ∧ uniqueKeys (applyOp cap c op) := by
  cases op with
  | put k v =>
    exact ⟨List.length_take_le cap _,
      unique_sublist (List.take_sublist cap _) (unique_insert k v hc.2)⟩
  | get k =>
    cases hit : lookup k c with
    | none => simpa [applyOp, touch, hit] using hc
    | some v =>
      have bound := Nat.le_trans (shorter_on_hit hit) hc.1
      simpa [applyOp, touch, hit] using And.intro bound (unique_insert k v hc.2)

private theorem fold_invariant (cap : Nat) (ops : List Op) (c : Cache)
    (hc : c.length ≤ cap ∧ uniqueKeys c) :
    let result := ops.foldl (applyOp cap) c
    result.length ≤ cap ∧ uniqueKeys result := by
  induction ops generalizing c with
  | nil => exact hc
  | cons op rest ih => exact ih _ (step_invariant cap c op hc)

theorem solution : Autoprize.Statement := by
  intro cap hcap
  constructor
  · intro ops
    exact fold_invariant cap ops [] ⟨Nat.zero_le cap, trivial⟩
  · intro c k v
    cases cap with
    | zero => contradiction
    | succ n => simp [put, lookup]
