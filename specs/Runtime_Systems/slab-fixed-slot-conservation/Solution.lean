-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #585)

import Spec
open Autoprize

theorem slab_step_inv (n : Nat) (s t : SlabState) (hst : SlabStep s t)
    (h1 : s.total = n) (h2 : s.allocated + s.free = n) :
    t.total = n ∧ t.allocated + t.free = n := by
  cases hst with
  | alloc hf =>
    refine ⟨h1, ?_⟩
    first | omega | (dsimp only; omega) | (simp only []; omega) | grind
  | dealloc ha =>
    refine ⟨h1, ?_⟩
    first | omega | (dsimp only; omega) | (simp only []; omega) | grind
  | resetAll =>
    refine ⟨h1, ?_⟩
    first | omega | (dsimp only; omega) | (simp only []; omega) | grind

theorem slab_reach_inv_gen (n : Nat) (s0 s : SlabState) :
    SlabReach s0 s → s0.total = n → s0.allocated + s0.free = n →
    s.total = n ∧ s.allocated + s.free = n := by
  intro h
  induction h with
  | refl =>
    intro h1 h2
    exact ⟨h1, h2⟩
  | step _ hs ih =>
    intro h1 h2
    have hh := ih h1 h2
    exact slab_step_inv n _ _ hs hh.1 hh.2

theorem slab_reach_inv (n : Nat) (s : SlabState) (h : SlabReach ⟨n, 0, n⟩ s) :
    s.total = n ∧ s.allocated + s.free = n := by
  apply slab_reach_inv_gen n ⟨n, 0, n⟩ s h
  · rfl
  · first | omega | (dsimp only; omega) | (simp only []; omega) | grind

theorem solution : Statement := by
  intro n s h
  have hh := slab_reach_inv n s h
  exact ⟨hh.1, hh.2, by omega⟩
