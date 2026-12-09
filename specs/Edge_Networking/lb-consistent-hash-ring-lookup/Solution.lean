-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #405)

import Spec
open Autoprize

theorem find_some_mem (key : Nat) :
    ∀ (l : List RingNode) (n : RingNode),
      l.find? (fun m => decide (key ≤ m.pos)) = some n → n ∈ l ∧ key ≤ n.pos := by
  intro l n h
  first
  | exact ⟨List.mem_of_find?_eq_some h, by simpa using List.find?_some h⟩
  | grind
  | (induction l with
      | nil => simp at h
      | cons a t ih =>
        by_cases ha : key ≤ a.pos
        · simp [List.find?_cons, ha] at h
          subst h
          exact ⟨by simp, ha⟩
        · simp [List.find?_cons, ha] at h
          have := ih h
          exact ⟨List.mem_cons_of_mem _ this.1, this.2⟩)

theorem find_none_all (key : Nat) :
    ∀ (l : List RingNode),
      l.find? (fun m => decide (key ≤ m.pos)) = none → ∀ m ∈ l, ¬ key ≤ m.pos := by
  intro l h m hm hk
  first
  | (rw [List.find?_eq_none] at h; exact (h m hm) (by simpa using hk))
  | simp_all [List.find?_eq_none]
  | grind

theorem lookup_none (ring : List RingNode) (key : Nat) :
    ringLookup ring key = none ↔ ring = [] := by
  unfold ringLookup
  cases ring with
  | nil => simp
  | cons a t =>
    constructor
    · intro h
      split at h
      · simp at h
      · simp at h
    · intro h
      simp at h

theorem lookup_mem (ring : List RingNode) (key : Nat) (n : RingNode) :
    ringLookup ring key = some n → n ∈ ring := by
  unfold ringLookup
  intro h
  split at h
  · rename_i m hm
    obtain rfl := Option.some.inj h
    exact (find_some_mem key ring _ hm).1
  · cases ring with
    | nil => simp at h
    | cons a t =>
      simp at h
      subst h
      simp

theorem lookup_ge (ring : List RingNode) (key : Nat) :
    (∃ m ∈ ring, key ≤ m.pos) →
      ∃ n, ringLookup ring key = some n ∧ n ∈ ring ∧ key ≤ n.pos := by
  intro ⟨m, hm, hk⟩
  unfold ringLookup
  split
  · rename_i x hx
    exact ⟨x, rfl, find_some_mem key ring x hx⟩
  · rename_i hx
    exact absurd hk (find_none_all key ring hx m hm)

theorem solution : Statement :=
  ⟨lookup_none, lookup_mem, lookup_ge⟩
