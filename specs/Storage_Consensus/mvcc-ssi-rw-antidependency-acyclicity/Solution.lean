-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1110)

import Spec
open Autoprize

theorem first {rw : Nat → Nat → Prop} {a b : Nat} (h : RwPath rw a b) : ∃ c, rw a c := by
  cases h with
  | one h => exact ⟨_, h⟩
  | step h _ => exact ⟨_, h⟩

theorem noloop (rw : Nat → Nat → Prop) (hnd : NoDangerousStructure rw) :
    ∀ a b, RwPath rw a b → a = b → False := by
  intro a b h
  cases h with
  | one h => intro e; subst e; exact hnd _ _ _ h h
  | step h hp => intro _; obtain ⟨c, hc⟩ := first hp; exact hnd _ _ _ h hc

theorem solution : Autoprize.Statement := by
  intro rw u hnd hp
  exact noloop rw hnd u u hp rfl
