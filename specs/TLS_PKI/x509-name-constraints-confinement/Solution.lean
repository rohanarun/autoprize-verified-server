-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #280)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro chain host h
  have h' := List.all_eq_true.mp h
  constructor
  · intro nc hnc e he
    have := h' nc hnc
    simp only [satisfiesNC, Bool.and_eq_true] at this
    obtain ⟨_, hx⟩ := this
    cases hs : isSubtreeOf e host
    · rfl
    · exfalso
      have hany : (nc.excluded.any fun e => isSubtreeOf e host) = true :=
        List.any_eq_true.mpr ⟨e, he, hs⟩
      rw [hany] at hx
      exact absurd hx (by decide)
  · intro nc hnc hne
    have := h' nc hnc
    simp only [satisfiesNC, Bool.and_eq_true] at this
    obtain ⟨hp, _⟩ := this
    have hE : nc.permitted.isEmpty = false := by
      cases hq : nc.permitted with
      | nil => exact absurd hq hne
      | cons _ _ => rfl
    rw [hE, Bool.false_or] at hp
    exact List.any_eq_true.mp hp
