namespace Autoprize

structure PIouringCqDrain1Ring where
  head : Nat
  tail : Nat

def PIouringCqDrain1Push (r : PIouringCqDrain1Ring) : PIouringCqDrain1Ring :=
  if r.tail - r.head < 4096 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PIouringCqDrain1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 4096 →
    (PIouringCqDrain1Push r).head ≤ (PIouringCqDrain1Push r).tail ∧
    (PIouringCqDrain1Push r).tail - (PIouringCqDrain1Push r).head ≤ 4096

end Autoprize
