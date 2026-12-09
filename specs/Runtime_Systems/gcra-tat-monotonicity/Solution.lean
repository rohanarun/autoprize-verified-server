-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #717)

import Spec
open Autoprize

theorem gcra_step_mono (T tau tat now : Nat) : tat ≤ (stepGcra T tau tat now).1 := by
  unfold stepGcra
  split
  · show tat ≤ Nat.max now tat + T
    exact Nat.le_trans (Nat.le_max_right now tat) (Nat.le_add_right _ _)
  · exact Nat.le_refl _

theorem solution : Statement := by
  intro T tau tat0 ts
  induction ts generalizing tat0 with
  | nil => exact Nat.le_refl _
  | cons t ts ih =>
    show tat0 ≤ runGcra T tau (stepGcra T tau tat0 t).1 ts
    exact Nat.le_trans (gcra_step_mono T tau tat0 t) (ih _)
