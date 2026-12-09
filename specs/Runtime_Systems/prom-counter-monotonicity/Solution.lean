-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #631)

import Spec
open Autoprize

theorem promFoldlEq : ∀ (deltas : List Nat) (init : Nat),
    deltas.foldl (· + ·) init = init + sumList deltas
  | [], init => by simp [sumList]
  | x :: xs, init => by
    simp only [List.foldl_cons, sumList]
    rw [promFoldlEq xs (init + x)]
    omega

theorem solution : Statement := by
  intro init deltas
  have h : applyInc init deltas = init + sumList deltas := promFoldlEq deltas init
  exact ⟨h, by omega⟩
