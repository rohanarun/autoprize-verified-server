-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #657)

import Spec
open Autoprize

theorem find_some_gen (p : Nat → Bool) (g : Nat) :
    ∀ l : List Nat, l.find? p = some g → g ∈ l ∧ p g = true := by
  intro l
  induction l with
  | nil => intro h; simp at h
  | cons x xs ih =>
    intro h
    by_cases hx : p x = true
    · have hxg : x = g := by
        first
        | simpa [List.find?, hx] using h
        | grind
      subst hxg
      exact ⟨by simp, hx⟩
    · have h' : xs.find? p = some g := by
        first
        | simpa [List.find?, hx] using h
        | grind
      obtain ⟨a, b⟩ := ih h'
      exact ⟨by simp [a], b⟩

theorem find_none_gen (p : Nat → Bool) :
    ∀ l : List Nat, l.find? p = none → ∀ x ∈ l, p x = false := by
  intro l
  induction l with
  | nil => intro _ x hx; simp at hx
  | cons y ys ih =>
    intro h x hx
    by_cases hy : p y = true
    · exfalso
      first
      | simp [List.find?, hy] at h
      | grind
    · have h' : ys.find? p = none := by
        first
        | simpa [List.find?, hy] using h
        | grind
      have hy' : p y = false := by
        first
        | simpa using hy
        | grind
      rcases List.mem_cons.mp hx with hxy | hx'
      · subst hxy; exact hy'
      · exact ih h' x hx'

theorem contains_true_mem (o : List Nat) (x : Nat) (h : o.contains x = true) : x ∈ o := by
  first
  | simpa using h
  | exact List.elem_iff.mp h
  | grind

theorem contains_false_not_mem (o : List Nat) (x : Nat) (h : o.contains x = false) : x ∉ o := by
  intro hm
  have h2 : o.contains x = true := by
    first
    | simpa using hm
    | exact List.elem_iff.mpr hm
    | grind
  rw [h] at h2
  exact Bool.false_ne_true h2

theorem fc_some (p o : List Nat) (g : Nat) (h : firstCommon p o = some g) : g ∈ p ∧ g ∈ o := by
  unfold firstCommon at h
  obtain ⟨a, b⟩ := find_some_gen (fun x => o.contains x) g p h
  exact ⟨a, contains_true_mem o g b⟩

theorem fc_none (p o : List Nat) (h : firstCommon p o = none) : ∀ x ∈ p, x ∉ o := by
  unfold firstCommon at h
  intro x hx
  exact contains_false_not_mem o x (find_none_gen (fun x => o.contains x) p h x hx)

theorem solution : Statement := by
  intro s c d g
  constructor
  · intro h
    unfold negotiateGroup at h
    cases h1 : firstCommon s c with
    | some g' =>
      rw [h1] at h
      have hg : g' = g := by
        first
        | simpa using h
        | (injection h)
        | grind
      subst hg
      exact fc_some s c g' h1
    | none =>
      rw [h1] at h
      cases h2 : firstCommon s d with
      | some g' => rw [h2] at h; first | simp at h | cases h | grind
      | none => rw [h2] at h; first | simp at h | cases h | grind
  · intro h
    unfold negotiateGroup at h
    cases h1 : firstCommon s c with
    | some g' => rw [h1] at h; first | simp at h | cases h | grind
    | none =>
      rw [h1] at h
      cases h2 : firstCommon s d with
      | some g' =>
        rw [h2] at h
        have hg : g' = g := by
          first
          | simpa using h
          | (injection h)
          | grind
        subst hg
        obtain ⟨a, b⟩ := fc_some s d g' h2
        exact ⟨a, b, fc_none s c h1⟩
      | none => rw [h2] at h; first | simp at h | cases h | grind
