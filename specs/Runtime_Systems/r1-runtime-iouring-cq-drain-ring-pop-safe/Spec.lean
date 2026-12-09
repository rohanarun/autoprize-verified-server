namespace Autoprize

structure PIouringCqDrain2Ring where
  head : Nat
  tail : Nat

def PIouringCqDrain2Pop (r : PIouringCqDrain2Ring) : PIouringCqDrain2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PIouringCqDrain2Ring, r.head ≤ r.tail →
    (PIouringCqDrain2Pop r).head ≤ (PIouringCqDrain2Pop r).tail ∧ r.head ≤ (PIouringCqDrain2Pop r).head

end Autoprize
