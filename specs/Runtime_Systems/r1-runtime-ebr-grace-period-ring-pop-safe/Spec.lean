namespace Autoprize

structure PEbrGracePeriod2Ring where
  head : Nat
  tail : Nat

def PEbrGracePeriod2Pop (r : PEbrGracePeriod2Ring) : PEbrGracePeriod2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PEbrGracePeriod2Ring, r.head ≤ r.tail →
    (PEbrGracePeriod2Pop r).head ≤ (PEbrGracePeriod2Pop r).tail ∧ r.head ≤ (PEbrGracePeriod2Pop r).head

end Autoprize
