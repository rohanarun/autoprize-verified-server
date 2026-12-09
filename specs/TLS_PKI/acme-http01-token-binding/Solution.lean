-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #694)

import Spec
open Autoprize

theorem acmeSplit : ∀ (t1 t2 r1 r2 : List Nat), 0 ∉ t1 → 0 ∉ t2 →
    t1 ++ 0 :: r1 = t2 ++ 0 :: r2 → t1 = t2 ∧ r1 = r2 := by
  intro t1
  induction t1 with
  | nil =>
    intro t2 r1 r2 _ h2 h
    cases t2 with
    | nil =>
      simp at h
      exact ⟨rfl, h⟩
    | cons b t2 =>
      simp only [List.nil_append, List.cons_append, List.cons.injEq] at h
      exact absurd (h.1 ▸ List.mem_cons_self) h2
  | cons a t1 ih =>
    intro t2 r1 r2 h1 h2 h
    cases t2 with
    | nil =>
      simp only [List.nil_append, List.cons_append, List.cons.injEq] at h
      exact absurd (h.1 ▸ List.mem_cons_self) h1
    | cons b t2 =>
      simp only [List.cons_append, List.cons.injEq] at h
      obtain ⟨hab, h⟩ := h
      have h1' : 0 ∉ t1 := fun hm => h1 (List.mem_cons_of_mem _ hm)
      have h2' : 0 ∉ t2 := fun hm => h2 (List.mem_cons_of_mem _ hm)
      obtain ⟨e1, e2⟩ := ih t2 r1 r2 h1' h2' h
      exact ⟨by rw [hab, e1], e2⟩

theorem solution : Statement := by
  intro k1 k2 h1 h2 h
  obtain ⟨a1, b1⟩ := k1
  obtain ⟨a2, b2⟩ := k2
  simp only [encodeKeyAuth] at h
  obtain ⟨e1, e2⟩ := acmeSplit a1 a2 b1 b2 h1 h2 h
  rw [e1, e2]
