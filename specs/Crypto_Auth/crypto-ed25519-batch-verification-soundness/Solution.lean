-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #980)

import Spec

namespace Autoprize

theorem add_medial {G : Type} (A : AbGroup G) (a b c d : G) :
    A.add (A.add a b) (A.add c d) = A.add (A.add a c) (A.add b d) := by
  rw [A.add_assoc a b (A.add c d)]
  rw [← A.add_assoc b c d]
  rw [A.add_comm b c]
  rw [A.add_assoc c b d]
  rw [← A.add_assoc a c (A.add b d)]

theorem smul_add {G : Type} (A : AbGroup G) :
    ∀ (n : Nat) (x y : G), smul A n (A.add x y) = A.add (smul A n x) (smul A n y)
  | 0, x, y => (A.zero_add A.zero).symm
  | n + 1, x, y => by
    show A.add (A.add x y) (smul A n (A.add x y)) =
      A.add (A.add x (smul A n x)) (A.add y (smul A n y))
    rw [smul_add A n x y]
    exact add_medial A x y (smul A n x) (smul A n y)

theorem sumS_eq {G : Type} (A : AbGroup G) :
    ∀ (items : List (SigItem G)),
      (∀ it, it ∈ items → it.sPt = A.add it.rPt it.kPt) →
      sumS A items = A.add (sumR A items) (sumK A items)
  | [], _ => (A.zero_add A.zero).symm
  | it :: rest, h => by
    have hs : it.sPt = A.add it.rPt it.kPt := h it (List.mem_cons_self ..)
    have hr : ∀ j, j ∈ rest → j.sPt = A.add j.rPt j.kPt :=
      fun j hj => h j (List.mem_cons_of_mem it hj)
    have ih := sumS_eq A rest hr
    show A.add (smul A it.weight it.sPt) (sumS A rest) =
      A.add (A.add (smul A it.weight it.rPt) (sumR A rest))
        (A.add (smul A it.weight it.kPt) (sumK A rest))
    rw [hs, smul_add A it.weight it.rPt it.kPt, ih]
    exact add_medial A (smul A it.weight it.rPt) (smul A it.weight it.kPt)
      (sumR A rest) (sumK A rest)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro G A items h
  exact Autoprize.sumS_eq A items h
