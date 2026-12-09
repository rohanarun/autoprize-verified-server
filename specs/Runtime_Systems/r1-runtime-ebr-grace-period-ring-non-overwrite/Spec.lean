namespace Autoprize

structure PEbrGracePeriod1Ring where
  head : Nat
  tail : Nat

def PEbrGracePeriod1Push (r : PEbrGracePeriod1Ring) : PEbrGracePeriod1Ring :=
  if r.tail - r.head < 64 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PEbrGracePeriod1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 64 →
    (PEbrGracePeriod1Push r).head ≤ (PEbrGracePeriod1Push r).tail ∧
    (PEbrGracePeriod1Push r).tail - (PEbrGracePeriod1Push r).head ≤ 64

end Autoprize
