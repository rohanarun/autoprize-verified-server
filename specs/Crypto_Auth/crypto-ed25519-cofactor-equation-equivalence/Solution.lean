-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #569)

import Spec
open Autoprize

theorem add_swap {G : Type} (A : AbGroup G) (x y z : G) :
    A.add x (A.add y z) = A.add y (A.add x z) := by
  rw [← A.add_assoc, A.add_comm x y, A.add_assoc]

theorem smul_add_distrib {G : Type} (A : AbGroup G) (r k : G) :
    ∀ n : Nat, smul A n (A.add r k) = A.add (smul A n r) (smul A n k) := by
  intro n
  induction n with
  | zero =>
    show A.zero = A.add A.zero A.zero
    rw [A.add_zero]
  | succ n ih =>
    show A.add (A.add r k) (smul A n (A.add r k))
      = A.add (A.add r (smul A n r)) (A.add k (smul A n k))
    rw [ih, A.add_assoc, A.add_assoc, add_swap A k (smul A n r) (smul A n k)]

theorem solution : Statement := by
  intro G A sb r ka h
  subst h
  exact smul_add_distrib A r ka 8
