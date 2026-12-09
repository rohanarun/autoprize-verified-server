-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #881)

import Spec
open Autoprize

def chaseLevInv (s : DequeState) : Prop :=
  s.top ≤ s.bottom ∧ (s.bottom - s.top) + s.popped + s.stolen = s.pushed

theorem chaseLevInv_init : chaseLevInv ⟨0, 0, 0, 0, 0⟩ := by
  unfold chaseLevInv
  exact ⟨Nat.le_refl 0, rfl⟩

theorem chaseLevInv_step {s t : DequeState} (h : DequeStep s t)
    (hi : chaseLevInv s) : chaseLevInv t := by
  unfold chaseLevInv at *
  obtain ⟨h1, h2⟩ := hi
  cases h with
  | push =>
    first
    | (dsimp only; omega)
    | (simp only at *; omega)
    | omega
    | grind
  | pop hlt =>
    first
    | (dsimp only; omega)
    | (simp only at *; omega)
    | omega
    | grind
  | steal hlt =>
    first
    | (dsimp only; omega)
    | (simp only at *; omega)
    | omega
    | grind

theorem chaseLevInv_reach {s t : DequeState} (h : DequeReach s t) :
    chaseLevInv s → chaseLevInv t := by
  induction h with
  | refl => intro hi; exact hi
  | step _ hs ih => intro hi; exact chaseLevInv_step hs (ih hi)

theorem solution : Statement := by
  intro s h
  exact chaseLevInv_reach h chaseLevInv_init
