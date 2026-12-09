namespace Autoprize

structure PStackCanaryGuard1Ring where
  head : Nat
  tail : Nat

def PStackCanaryGuard1Push (r : PStackCanaryGuard1Ring) : PStackCanaryGuard1Ring :=
  if r.tail - r.head < 65536 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PStackCanaryGuard1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 65536 →
    (PStackCanaryGuard1Push r).head ≤ (PStackCanaryGuard1Push r).tail ∧
    (PStackCanaryGuard1Push r).tail - (PStackCanaryGuard1Push r).head ≤ 65536

end Autoprize
