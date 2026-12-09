namespace Autoprize

structure PChaseLevDeque2Ring where
  head : Nat
  tail : Nat

def PChaseLevDeque2Pop (r : PChaseLevDeque2Ring) : PChaseLevDeque2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PChaseLevDeque2Ring, r.head ≤ r.tail →
    (PChaseLevDeque2Pop r).head ≤ (PChaseLevDeque2Pop r).tail ∧ r.head ≤ (PChaseLevDeque2Pop r).head

end Autoprize
