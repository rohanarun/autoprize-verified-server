namespace Autoprize

structure PXdpL4DnatCsum1Ring where
  head : Nat
  tail : Nat

def PXdpL4DnatCsum1Push (r : PXdpL4DnatCsum1Ring) : PXdpL4DnatCsum1Ring :=
  if r.tail - r.head < 1500 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PXdpL4DnatCsum1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1500 →
    (PXdpL4DnatCsum1Push r).head ≤ (PXdpL4DnatCsum1Push r).tail ∧
    (PXdpL4DnatCsum1Push r).tail - (PXdpL4DnatCsum1Push r).head ≤ 1500

end Autoprize
