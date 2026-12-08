-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #387)

import Spec
open Autoprize

theorem evalAuditPath_inj (H : Nat -> Nat -> Nat)
    (hH : ∀ a1 b1 a2 b2, H a1 b1 = H a2 b2 -> a1 = a2 ∧ b1 = b2) :
    ∀ (path : List (Bool × Nat)) (a b : Nat),
      evalAuditPath H a path = evalAuditPath H b path -> a = b := by
  intro path
  induction path with
  | nil =>
    intro a b h
    exact h
  | cons p rest ih =>
    obtain ⟨r, s⟩ := p
    intro a b h
    cases r with
    | true =>
      have h2 : H a s = H b s := ih (H a s) (H b s) h
      exact (hH _ _ _ _ h2).1
    | false =>
      have h2 : H s a = H s b := ih (H s a) (H s b) h
      exact (hH _ _ _ _ h2).2

theorem solution : Statement := by
  intro H hH leaf1 leaf2 path h
  exact evalAuditPath_inj H hH path leaf1 leaf2 h
