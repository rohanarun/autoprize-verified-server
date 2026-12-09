namespace Autoprize

structure PArenaBumpBounds1Ring where
  head : Nat
  tail : Nat

def PArenaBumpBounds1Push (r : PArenaBumpBounds1Ring) : PArenaBumpBounds1Ring :=
  if r.tail - r.head < 65536 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PArenaBumpBounds1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 65536 →
    (PArenaBumpBounds1Push r).head ≤ (PArenaBumpBounds1Push r).tail ∧
    (PArenaBumpBounds1Push r).tail - (PArenaBumpBounds1Push r).head ≤ 65536

end Autoprize
