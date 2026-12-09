-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1010)

import Spec

namespace Autoprize

theorem updMap_pair (f : Nat → Nat) (t v t1 t2 : Nat) (hne : t1 ≠ t2) :
    updMap f t v t1 = f t1 ∨ updMap f t v t2 = f t2 := by
  by_cases h : t1 = t
  · right
    have h2 : t2 ≠ t := by
      intro hh
      exact hne (h.trans hh.symm)
    simp only [updMap, if_neg h2]
  · left
    simp only [updMap, if_neg h]

theorem quota_step_inv (quota a a' : Nat → Nat) (h : Step quota a a')
    (ih : ∀ t, a t ≤ quota t) : ∀ t, a' t ≤ quota t := by
  cases h with
  | admit t hlt =>
      intro x
      by_cases hx : x = t
      · have hqx : a x ≤ quota x := ih x
        subst hx
        rw [updMap, if_pos rfl]
        omega
      · rw [updMap, if_neg hx]
        exact ih x
  | complete t hpos =>
      intro x
      by_cases hx : x = t
      · have hqx : a x ≤ quota x := ih x
        subst hx
        rw [updMap, if_pos rfl]
        omega
      · rw [updMap, if_neg hx]
        exact ih x

theorem reach_quota (quota : Nat → Nat) {a : Nat → Nat} (h : Reachable quota a) :
    ∀ t, a t ≤ quota t := by
  induction h with
  | base => intro t; simp
  | step _ hs ih => exact quota_step_inv quota _ _ hs ih

end Autoprize

theorem solution : Autoprize.Statement := by
  intro quota a hreach
  constructor
  · exact Autoprize.reach_quota quota hreach
  · intro a' t1 t2 hstep hne
    cases hstep with
    | admit t hlt =>
        exact Autoprize.updMap_pair a t (a t + 1) t1 t2 hne
    | complete t hpos =>
        exact Autoprize.updMap_pair a t (a t - 1) t1 t2 hne
