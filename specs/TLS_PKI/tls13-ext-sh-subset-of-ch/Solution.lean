-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #625)

import Spec
open Autoprize

theorem contains_of_mem (x : Nat) (xs : List Nat) (h : x ∈ xs) : xs.contains x = true := by
  first
  | simp [h]
  | exact List.contains_iff_mem.mpr h
  | grind

theorem hasNoDups_cons_true (x : Nat) (xs : List Nat) (h : hasNoDups (x :: xs) = true) :
    xs.contains x = false ∧ hasNoDups xs = true := by
  have h' : (!(xs.contains x) && hasNoDups xs) = true := h
  cases hc : xs.contains x with
  | true =>
    rw [hc] at h'
    first | simp at h' | exact absurd h' (by decide) | grind
  | false =>
    rw [hc] at h'
    refine ⟨rfl, ?_⟩
    first | simpa using h' | exact h' | grind

theorem hasNoDups_nodup : ∀ l : List Nat, hasNoDups l = true → nodupProp l := by
  intro l
  induction l with
  | nil => intro _; exact True.intro
  | cons x xs ih =>
    intro h
    have hc := hasNoDups_cons_true x xs h
    refine ⟨?_, ih hc.2⟩
    intro hm
    have ht := contains_of_mem x xs hm
    rw [hc.1] at ht
    exact Bool.noConfusion ht

theorem mem_of_contains (x : Nat) (ch : List Nat) (h : ch.contains x = true) : x ∈ ch := by
  first
  | simpa using h
  | exact List.contains_iff_mem.mp h
  | grind

theorem allOffered_cons_true (ch : List Nat) (x : Nat) (xs : List Nat)
    (h : allOffered ch (x :: xs) = true) :
    ch.contains x = true ∧ allOffered ch xs = true := by
  have h' : (ch.contains x && allOffered ch xs) = true := h
  cases hc : ch.contains x with
  | true =>
    rw [hc] at h'
    refine ⟨rfl, ?_⟩
    first | simpa using h' | exact h' | grind
  | false =>
    rw [hc] at h'
    first | simp at h' | exact absurd h' (by decide) | grind

theorem allOffered_mem (ch : List Nat) : ∀ l : List Nat,
    allOffered ch l = true → ∀ e ∈ l, e ∈ ch := by
  intro l
  induction l with
  | nil =>
    intro _ e he
    first | simp at he | cases he
  | cons x xs ih =>
    intro h e he
    have hc := allOffered_cons_true ch x xs h
    cases he with
    | head => exact mem_of_contains x ch hc.1
    | tail _ hm => exact ih hc.2 e hm

theorem validate_split (ch sh : List Nat) (h : validateServerExts ch sh = true) :
    hasNoDups sh = true ∧ allOffered ch sh = true := by
  have h' : (hasNoDups sh && allOffered ch sh) = true := h
  cases h1 : hasNoDups sh with
  | false =>
    rw [h1] at h'
    first | simp at h' | exact absurd h' (by decide) | grind
  | true =>
    rw [h1] at h'
    refine ⟨rfl, ?_⟩
    first | simpa using h' | exact h' | grind

theorem solution : Statement := by
  intro ch sh h
  have hs := validate_split ch sh h
  exact ⟨hasNoDups_nodup sh hs.1, allOffered_mem ch sh hs.2⟩
