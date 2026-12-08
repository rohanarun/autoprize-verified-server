-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #379)

import Spec
open Autoprize

theorem lookup_zero (stat dyn : List Nat) : hpackLookup stat dyn 0 = none := by
  simp [hpackLookup]

theorem lookup_static (stat dyn : List Nat) (idx : Nat)
    (h1 : 1 ≤ idx) (h2 : idx ≤ stat.length) :
    hpackLookup stat dyn idx = stat[idx - 1]? := by
  unfold hpackLookup
  rw [if_neg (by omega), if_pos h2]

theorem lookup_dynamic (stat dyn : List Nat) (idx : Nat)
    (h1 : stat.length < idx) :
    hpackLookup stat dyn idx = dyn[idx - stat.length - 1]? := by
  unfold hpackLookup
  rw [if_neg (by omega), if_neg (by omega)]

theorem lookup_oob (stat dyn : List Nat) (idx : Nat)
    (h : stat.length + dyn.length < idx) :
    hpackLookup stat dyn idx = none := by
  rw [lookup_dynamic stat dyn idx (by omega)]
  exact List.getElem?_eq_none (by omega)

theorem solution : Statement :=
  ⟨fun stat dyn => lookup_zero stat dyn,
   fun stat dyn idx h1 h2 => lookup_static stat dyn idx h1 h2,
   fun stat dyn idx h1 _ => lookup_dynamic stat dyn idx h1,
   fun stat dyn idx h => lookup_oob stat dyn idx h⟩
