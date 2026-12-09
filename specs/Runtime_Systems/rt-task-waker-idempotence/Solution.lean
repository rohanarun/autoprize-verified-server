-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #504)

import Spec
open Autoprize

theorem nodup_append_single (l : List Nat) (t : Nat) (h : NoDup l) (ht : t ∉ l) :
    NoDup (l ++ [t]) := by
  induction l with
  | nil => simp [NoDup]
  | cons x xs ih =>
    have h' : x ∉ xs ∧ NoDup xs := h
    have ht' : t ∉ xs := fun hm => ht (List.mem_cons_of_mem x hm)
    have hxt : x ≠ t := fun e => ht (by subst e; exact List.mem_cons_self)
    show x ∉ xs ++ [t] ∧ NoDup (xs ++ [t])
    refine ⟨?_, ih h'.2 ht'⟩
    intro hm
    rcases List.mem_append.mp hm with h1 | h1
    · exact h'.1 h1
    · exact hxt (List.mem_singleton.mp h1)

theorem inv_init : QueueInv ⟨[], fun _ => false⟩ := by
  unfold QueueInv
  refine ⟨trivial, ?_⟩
  intro t
  simp

theorem inv_wakeNew (q : List Nat) (f : Nat → Bool) (t : Nat) (hNot : f t = false)
    (h : QueueInv ⟨q, f⟩) :
    QueueInv ⟨q ++ [t], fun x => if x == t then true else f x⟩ := by
  unfold QueueInv at h ⊢
  obtain ⟨hnd, hiff⟩ := h
  have hnd0 : NoDup q := hnd
  have hiff0 : ∀ x, f x = true ↔ x ∈ q := hiff
  have ht : t ∉ q := fun hm => by
    have h1 := (hiff0 t).2 hm
    rw [hNot] at h1
    exact Bool.false_ne_true h1
  refine ⟨nodup_append_single q t hnd0 ht, ?_⟩
  intro x
  by_cases e : x = t
  · subst e
    first
      | simp
      | grind
  · have hx := hiff0 x
    first
      | simp [e, hx]
      | grind

theorem inv_popHead (t : Nat) (rest : List Nat) (q : Nat → Bool)
    (h : QueueInv ⟨t :: rest, q⟩) :
    QueueInv ⟨rest, fun x => if x == t then false else q x⟩ := by
  unfold QueueInv at h ⊢
  obtain ⟨hnd, hiff⟩ := h
  have hnd' : t ∉ rest ∧ NoDup rest := hnd
  have hiff0 : ∀ x, q x = true ↔ x ∈ t :: rest := hiff
  refine ⟨hnd'.2, ?_⟩
  intro x
  by_cases e : x = t
  · subst e
    first
      | simp [hnd'.1]
      | grind
  · have hx := hiff0 x
    have hx' : q x = true ↔ x ∈ rest := by
      first
        | simp [e] at hx; exact hx
        | grind
    first
      | simp [e, hx']
      | grind

theorem inv_step (s1 s2 : WakerQueue) (hs : WakerStep s1 s2) (h : QueueInv s1) :
    QueueInv s2 := by
  cases hs with
  | wakeNew _ t hNot => exact inv_wakeNew _ _ t hNot h
  | wakeAlready _ _ _ => exact h
  | popHead t rest q => exact inv_popHead t rest q h

theorem inv_reach (s1 s2 : WakerQueue) :
    WakerReach s1 s2 → QueueInv s1 → QueueInv s2 := by
  intro hr
  induction hr with
  | refl => exact id
  | step _ hs ih => exact fun h => inv_step _ _ hs (ih h)

theorem solution : Statement := by
  intro s hr
  exact inv_reach _ _ hr inv_init
