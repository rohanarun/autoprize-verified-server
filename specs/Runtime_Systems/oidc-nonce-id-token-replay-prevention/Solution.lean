-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #848)

import Spec
open Autoprize

namespace Autoprize

def NonceInv (c : NonceClient) : Prop :=
  noDupNonces c.consumed ∧ (∀ n : Nat, c.pendingNonce = some n → n ∉ c.consumed)

theorem noDup_cons (x : Nat) (xs : List Nat) (hx : x ∉ xs) (h : noDupNonces xs) :
    noDupNonces (x :: xs) := by
  show x ∉ xs ∧ noDupNonces xs
  exact ⟨hx, h⟩

theorem nonceInv_init : NonceInv { pendingNonce := none, consumed := [] } := by
  refine ⟨?_, ?_⟩
  · show True
    trivial
  · intro n hn
    simp at hn

theorem nonceInv_step (c d : NonceClient) (hs : NonceStep c d) (h : NonceInv c) :
    NonceInv d := by
  cases hs with
  | startAuth n hFresh =>
    refine ⟨h.1, ?_⟩
    intro m hm
    have hnm : n = m := Option.some.inj hm
    subst hnm
    exact hFresh
  | acceptIdToken n hMatch hFresh =>
    refine ⟨noDup_cons n c.consumed hFresh h.1, ?_⟩
    intro m hm
    simp at hm

theorem nonceInv_reach (c1 c2 : NonceClient) (hr : NonceReach c1 c2) :
    NonceInv c1 → NonceInv c2 := by
  induction hr with
  | refl c => intro h; exact h
  | step hs _ ih =>
    intro h
    exact ih (nonceInv_step _ _ hs h)

end Autoprize

theorem solution : Statement := by
  intro c hr
  exact nonceInv_reach _ _ hr nonceInv_init
