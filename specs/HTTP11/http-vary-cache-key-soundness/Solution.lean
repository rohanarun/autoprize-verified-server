-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #383)

import Spec
open Autoprize

theorem map_eq_iff_pointwise (l : List Nat) (f g : Nat → Option Nat) :
    l.map f = l.map g ↔ ∀ h ∈ l, f h = g h := by
  induction l with
  | nil => simp
  | cons a t ih => simp [ih]

theorem varyKey_eq_iff (vh : List Nat) (r1 r2 : Nat → Option Nat) :
    varyKey vh r1 = varyKey vh r2 ↔ ∀ h ∈ vh, r1 h = r2 h := by
  unfold varyKey
  exact map_eq_iff_pointwise vh r1 r2

theorem varyKey_ne_of_disagree (vh : List Nat) (r1 r2 : Nat → Option Nat) (h : Nat)
    (hm : h ∈ vh) (hne : r1 h ≠ r2 h) :
    varyKey vh r1 ≠ varyKey vh r2 := by
  intro heq
  exact hne ((varyKey_eq_iff vh r1 r2).mp heq h hm)

theorem solution : Statement := by
  refine ⟨?_, ?_⟩
  · intro vh r1 r2 h hm hne
    exact varyKey_ne_of_disagree vh r1 r2 h hm hne
  · intro vh r1 r2
    exact varyKey_eq_iff vh r1 r2
