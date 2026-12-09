-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #654)

import Spec
open Autoprize

theorem inv_step (s t : RcObj) (h : RcStep s t)
    (hi : s.alive = true ↔ s.rc > 0) : (t.alive = true ↔ t.rc > 0) := by
  cases h with
  | clone hPos =>
    have ha : s.alive = true := hi.mpr hPos
    exact ⟨fun _ => Nat.succ_pos _, fun _ => ha⟩
  | dropNonLast hGt =>
    have ha : s.alive = true := hi.mpr (by omega)
    exact ⟨fun _ => by show s.rc - 1 > 0; omega, fun _ => ha⟩
  | dropLast hOne =>
    constructor
    · intro hf
      exact absurd hf (by decide)
    · intro hz
      exact absurd hz (Nat.lt_irrefl 0)

theorem reach_inv {s t : RcObj} (h : RcReach s t) :
    (s.alive = true ↔ s.rc > 0) → (t.alive = true ↔ t.rc > 0) := by
  induction h with
  | refl => exact id
  | step _ hst ih => exact fun h0 => inv_step _ _ hst (ih h0)

theorem solution : Statement := by
  intro s h
  exact reach_inv h ⟨fun _ => Nat.one_pos, fun _ => rfl⟩
