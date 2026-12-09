namespace Autoprize

structure PBackpressureSem1Ring where
  head : Nat
  tail : Nat

def PBackpressureSem1Push (r : PBackpressureSem1Ring) : PBackpressureSem1Ring :=
  if r.tail - r.head < 512 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PBackpressureSem1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 512 →
    (PBackpressureSem1Push r).head ≤ (PBackpressureSem1Push r).tail ∧
    (PBackpressureSem1Push r).tail - (PBackpressureSem1Push r).head ≤ 512

end Autoprize
