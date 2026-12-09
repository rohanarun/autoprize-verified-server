-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #684)

import Spec
open Autoprize

theorem contains_true_iff_mem (l : List Nat) (a : Nat) :
    l.contains a = true ↔ a ∈ l := by
  first
  | simp
  | grind
  | exact List.contains_iff_mem

theorem pred_true_iff (c k : List Nat) (x : Nat) :
    (c.contains x && k.contains x) = true ↔ (x ∈ c ∧ x ∈ k) := by
  rw [Bool.and_eq_true, contains_true_iff_mem, contains_true_iff_mem]

theorem find_cons_pos (c k xs : List Nat) (x : Nat)
    (hx : (c.contains x && k.contains x) = true) :
    (x :: xs).find? (fun y => c.contains y && k.contains y) = some x := by
  have hm := (pred_true_iff c k x).mp hx
  have h1 : x ∈ c := hm.1
  have h2 : x ∈ k := hm.2
  first
  | simp only [List.find?_cons, hx]
  | simp [List.find?_cons, h1, h2]
  | exact List.find?_cons_of_pos _ hx
  | (simp [List.find?_cons]; split <;> simp_all)
  | grind [List.find?_cons]

theorem find_cons_neg (c k xs : List Nat) (x : Nat)
    (hx : ¬ (c.contains x && k.contains x) = true) :
    (x :: xs).find? (fun y => c.contains y && k.contains y)
      = xs.find? (fun y => c.contains y && k.contains y) := by
  have hf : (c.contains x && k.contains x) = false := by
    first
    | simpa using hx
    | (revert hx; cases (c.contains x && k.contains x) <;> simp)
  have hn : ¬ (x ∈ c ∧ x ∈ k) := fun h => hx ((pred_true_iff c k x).mpr h)
  first
  | simp only [List.find?_cons, hf]
  | exact List.find?_cons_of_neg _ hx
  | (simp [List.find?_cons]; split <;> simp_all)
  | (simp only [List.find?_cons]; split <;> simp_all)
  | grind [List.find?_cons]

theorem sel_some (c k : List Nat) :
    ∀ (s : List Nat) (a : Nat),
      s.find? (fun y => c.contains y && k.contains y) = some a →
        a ∈ s ∧ a ∈ c ∧ a ∈ k := by
  intro s
  induction s with
  | nil =>
    intro a h
    simp at h
  | cons x xs ih =>
    intro a h
    by_cases hx : (c.contains x && k.contains x) = true
    · rw [find_cons_pos c k xs x hx] at h
      have hxa : x = a := Option.some.inj h
      subst hxa
      have hm := (pred_true_iff c k x).mp hx
      refine ⟨?_, hm.1, hm.2⟩
      simp
    · rw [find_cons_neg c k xs x hx] at h
      have r := ih a h
      refine ⟨?_, r.2.1, r.2.2⟩
      simp [r.1]

theorem sel_none (c k : List Nat) :
    ∀ (s : List Nat),
      s.find? (fun y => c.contains y && k.contains y) = none ↔
        ∀ a, ¬ (a ∈ s ∧ a ∈ c ∧ a ∈ k) := by
  intro s
  induction s with
  | nil =>
    constructor
    · intro _ a h
      have h1 := h.1
      simp at h1
    · intro _
      simp
  | cons x xs ih =>
    by_cases hx : (c.contains x && k.contains x) = true
    · rw [find_cons_pos c k xs x hx]
      have hm := (pred_true_iff c k x).mp hx
      constructor
      · intro h
        simp at h
      · intro h
        exfalso
        apply h x
        refine ⟨?_, hm.1, hm.2⟩
        simp
    · rw [find_cons_neg c k xs x hx, ih]
      constructor
      · intro h a ha
        rcases List.mem_cons.mp ha.1 with e | e
        · subst e
          exact hx ((pred_true_iff c k a).mpr ⟨ha.2.1, ha.2.2⟩)
        · exact h a ⟨e, ha.2.1, ha.2.2⟩
      · intro h a ha
        apply h a
        refine ⟨?_, ha.2.1, ha.2.2⟩
        simp [ha.1]

theorem solution : Statement := by
  intro sAlgs cAlgs kAlgs
  exact ⟨fun a h => sel_some cAlgs kAlgs sAlgs a h, sel_none cAlgs kAlgs sAlgs⟩
