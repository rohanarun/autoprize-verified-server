-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #476)

import Spec
open Autoprize

theorem spsc_reach_inv (cap : Nat) (t : SpscState)
    (h : SpscReach ⟨cap, 0, 0⟩ t) :
    t.cap = cap ∧ t.head ≤ t.tail ∧ t.tail - t.head ≤ cap := by
  induction h with
  | refl =>
    first
      | exact ⟨rfl, Nat.le_refl 0, Nat.zero_le cap⟩
      | simp
      | grind
  | step _ hstep ih =>
    obtain ⟨h1, h2, h3⟩ := ih
    cases hstep with
    | push hSp =>
      refine ⟨?_, ?_, ?_⟩
      all_goals (first
        | exact h1
        | omega
        | (simp only at *; omega)
        | (simp at *; omega)
        | grind)
    | pop hN =>
      refine ⟨?_, ?_, ?_⟩
      all_goals (first
        | exact h1
        | omega
        | (simp only at *; omega)
        | (simp at *; omega)
        | grind)

theorem solution : Statement := by
  intro cap s h
  exact spsc_reach_inv cap s h
