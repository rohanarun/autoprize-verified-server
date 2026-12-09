namespace Autoprize

structure PStackCanaryGuard2Ring where
  head : Nat
  tail : Nat

def PStackCanaryGuard2Pop (r : PStackCanaryGuard2Ring) : PStackCanaryGuard2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PStackCanaryGuard2Ring, r.head ≤ r.tail →
    (PStackCanaryGuard2Pop r).head ≤ (PStackCanaryGuard2Pop r).tail ∧ r.head ≤ (PStackCanaryGuard2Pop r).head

end Autoprize
