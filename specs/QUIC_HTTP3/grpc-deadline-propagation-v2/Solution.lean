-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1114)

import Spec

namespace Autoprize

theorem step_le (cur : Nat) (h : HopSpec) : stepDeadline cur h ≤ cur := by
  unfold stepDeadline
  exact Nat.min_le_left cur (h.hopNow + h.hopTimeout)

theorem fold_le : ∀ (hops : List HopSpec) (acc : Nat),
    hops.foldl stepDeadline acc ≤ acc := by
  intro hops
  induction hops with
  | nil => intro acc; exact Nat.le_refl acc
  | cons a rest ih =>
    intro acc
    rw [List.foldl_cons]
    exact Nat.le_trans (ih (stepDeadline acc a)) (step_le acc a)

end Autoprize

open Autoprize

theorem solution : Autoprize.Statement := by
  refine ⟨?_, ?_⟩
  · intro root hops
    exact fold_le hops root
  · intro root now hops h
    exact Nat.le_trans (fold_le hops root) h
