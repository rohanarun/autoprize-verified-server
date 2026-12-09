namespace Autoprize

structure PBackpressureSem2Ring where
  head : Nat
  tail : Nat

def PBackpressureSem2Pop (r : PBackpressureSem2Ring) : PBackpressureSem2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PBackpressureSem2Ring, r.head ≤ r.tail →
    (PBackpressureSem2Pop r).head ≤ (PBackpressureSem2Pop r).tail ∧ r.head ≤ (PBackpressureSem2Pop r).head

end Autoprize
