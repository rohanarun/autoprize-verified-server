namespace Autoprize

structure PArenaBumpBounds2Ring where
  head : Nat
  tail : Nat

def PArenaBumpBounds2Pop (r : PArenaBumpBounds2Ring) : PArenaBumpBounds2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PArenaBumpBounds2Ring, r.head ≤ r.tail →
    (PArenaBumpBounds2Pop r).head ≤ (PArenaBumpBounds2Pop r).tail ∧ r.head ≤ (PArenaBumpBounds2Pop r).head

end Autoprize
