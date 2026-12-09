-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #641)

import Spec
open Autoprize

theorem mem_filterNonGrease (xs : List Nat) (v : Nat) :
    v ∈ filterNonGrease xs ↔ v ∈ xs ∧ isGrease v = false := by
  first
    | simp [filterNonGrease, List.mem_filter]
    | (unfold filterNonGrease; rw [List.mem_filter]; cases isGrease v <;> simp)
    | (unfold filterNonGrease; grind)

theorem find_some_pred (s c : List Nat) (v : Nat)
    (h : negotiateNonGrease s c = some v) :
    (filterNonGrease c).contains v = true := by
  unfold negotiateNonGrease at h
  first
    | exact List.find?_some h
    | grind

theorem find_some_mem (s c : List Nat) (v : Nat)
    (h : negotiateNonGrease s c = some v) :
    v ∈ filterNonGrease s := by
  unfold negotiateNonGrease at h
  first
    | exact List.mem_of_find?_eq_some h
    | grind

theorem contains_mem (l : List Nat) (v : Nat)
    (h : l.contains v = true) : v ∈ l := by
  first
    | simpa using h
    | exact List.contains_iff_mem.mp h
    | grind

theorem negotiate_spec (s c : List Nat) (v : Nat)
    (h : negotiateNonGrease s c = some v) :
    isGrease v = false ∧ v ∈ s ∧ v ∈ c := by
  have h1 := contains_mem _ _ (find_some_pred s c v h)
  have h2 := find_some_mem s c v h
  rw [mem_filterNonGrease] at h1 h2
  exact ⟨h2.2, h2.1, h1.1⟩

theorem solution : Statement :=
  ⟨by decide, by decide, by decide, negotiate_spec⟩
