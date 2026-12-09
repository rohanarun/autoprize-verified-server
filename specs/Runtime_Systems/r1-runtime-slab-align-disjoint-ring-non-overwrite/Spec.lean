namespace Autoprize

structure PSlabAlignDisjoint1Ring where
  head : Nat
  tail : Nat

def PSlabAlignDisjoint1Push (r : PSlabAlignDisjoint1Ring) : PSlabAlignDisjoint1Ring :=
  if r.tail - r.head < 4096 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PSlabAlignDisjoint1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 4096 →
    (PSlabAlignDisjoint1Push r).head ≤ (PSlabAlignDisjoint1Push r).tail ∧
    (PSlabAlignDisjoint1Push r).tail - (PSlabAlignDisjoint1Push r).head ≤ 4096

end Autoprize
