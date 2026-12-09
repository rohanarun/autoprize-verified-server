-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #917)

import Spec
open Autoprize

theorem alloc_valid_aux (x : Nat) (fs allocs : List Nat)
    (h1 : listNoDup (x :: fs)) (h2 : listNoDup allocs)
    (h3 : ∀ y : Nat, y ∈ x :: fs → y ∉ allocs) :
    listNoDup fs ∧ listNoDup (x :: allocs) ∧ (∀ y : Nat, y ∈ fs → y ∉ x :: allocs) := by
  simp only [listNoDup] at h1 ⊢
  obtain ⟨hx, hfs⟩ := h1
  have hxa : x ∉ allocs := h3 x (by simp)
  refine ⟨hfs, ⟨hxa, h2⟩, ?_⟩
  intro y hy hmem
  rw [List.mem_cons] at hmem
  rcases hmem with hyx | hmem
  · subst hyx
    exact hx hy
  · exact h3 y (List.mem_cons_of_mem _ hy) hmem

theorem release_valid_aux (x : Nat) (fs allocs : List Nat)
    (h1 : listNoDup fs) (h2 : listNoDup (x :: allocs))
    (h3 : ∀ y : Nat, y ∈ fs → y ∉ x :: allocs) :
    listNoDup (x :: fs) ∧ listNoDup allocs ∧ (∀ y : Nat, y ∈ x :: fs → y ∉ allocs) := by
  simp only [listNoDup] at h2 ⊢
  obtain ⟨hx, hal⟩ := h2
  have hxf : x ∉ fs := by
    intro hm
    exact h3 x hm (by simp)
  refine ⟨⟨hxf, h1⟩, hal, ?_⟩
  intro y hy hmem
  rw [List.mem_cons] at hy
  rcases hy with hyx | hy
  · subst hyx
    exact hx hmem
  · exact h3 y hy (List.mem_cons_of_mem _ hmem)

theorem step_valid {p q : PortPool} (hs : PoolStep p q) (hv : poolValid p) : poolValid q := by
  cases hs with
  | alloc x fs allocs =>
    exact alloc_valid_aux x fs allocs hv.1 hv.2.1 hv.2.2
  | release x fs allocs =>
    exact release_valid_aux x fs allocs hv.1 hv.2.1 hv.2.2

theorem step_len {p q : PortPool} (hs : PoolStep p q) :
    q.free.length + q.allocated.length = p.free.length + p.allocated.length := by
  cases hs with
  | alloc x fs allocs =>
    simp only [List.length_cons]
    omega
  | release x fs allocs =>
    simp only [List.length_cons]
    omega

theorem reach_inv {p q : PortPool} (hr : PoolReach p q) :
    poolValid p →
    poolValid q ∧ q.free.length + q.allocated.length = p.free.length + p.allocated.length := by
  induction hr with
  | refl p =>
    intro hv
    exact ⟨hv, rfl⟩
  | step hs _ ih =>
    intro hv
    obtain ⟨hv', hl⟩ := ih (step_valid hs hv)
    exact ⟨hv', hl.trans (step_len hs)⟩

theorem solution : Statement := by
  intro p0 p1 hv hr
  exact reach_inv hr hv
