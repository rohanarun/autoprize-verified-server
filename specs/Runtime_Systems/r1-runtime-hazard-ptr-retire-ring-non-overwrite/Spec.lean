namespace Autoprize

structure PHazardPtrRetire1Ring where
  head : Nat
  tail : Nat

def PHazardPtrRetire1Push (r : PHazardPtrRetire1Ring) : PHazardPtrRetire1Ring :=
  if r.tail - r.head < 128 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PHazardPtrRetire1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 128 →
    (PHazardPtrRetire1Push r).head ≤ (PHazardPtrRetire1Push r).tail ∧
    (PHazardPtrRetire1Push r).tail - (PHazardPtrRetire1Push r).head ≤ 128

end Autoprize
