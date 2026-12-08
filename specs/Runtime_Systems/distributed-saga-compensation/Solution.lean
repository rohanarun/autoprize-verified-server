-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #137)

import Spec
open Autoprize

theorem step_inv (s s' : State) (hst : Step s s')
    (ih : (s.phase = .aborted -> s.completed = []) ∧
      (s.phase = .forward ∨ s.phase = .done -> s.compensated = [])) :
    (s'.phase = .aborted -> s'.completed = []) ∧
    (s'.phase = .forward ∨ s'.phase = .done -> s'.compensated = []) := by
  cases hst <;> simp_all

theorem solution : Statement := by
  intro s h
  induction h with
  | init => exact ⟨fun _ => rfl, fun _ => rfl⟩
  | step _ hst ih => exact step_inv _ _ hst ih
