namespace Autoprize

structure PChaseLevDeque1Ring where
  head : Nat
  tail : Nat

def PChaseLevDeque1Push (r : PChaseLevDeque1Ring) : PChaseLevDeque1Ring :=
  if r.tail - r.head < 2048 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PChaseLevDeque1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 2048 →
    (PChaseLevDeque1Push r).head ≤ (PChaseLevDeque1Push r).tail ∧
    (PChaseLevDeque1Push r).tail - (PChaseLevDeque1Push r).head ≤ 2048

end Autoprize
