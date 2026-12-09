namespace Autoprize

structure PSlabAlignDisjoint2Ring where
  head : Nat
  tail : Nat

def PSlabAlignDisjoint2Pop (r : PSlabAlignDisjoint2Ring) : PSlabAlignDisjoint2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PSlabAlignDisjoint2Ring, r.head ≤ r.tail →
    (PSlabAlignDisjoint2Pop r).head ≤ (PSlabAlignDisjoint2Pop r).tail ∧ r.head ≤ (PSlabAlignDisjoint2Pop r).head

end Autoprize
