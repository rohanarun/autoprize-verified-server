namespace Autoprize

structure PXdpL4DnatCsum2Ring where
  head : Nat
  tail : Nat

def PXdpL4DnatCsum2Pop (r : PXdpL4DnatCsum2Ring) : PXdpL4DnatCsum2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PXdpL4DnatCsum2Ring, r.head ≤ r.tail →
    (PXdpL4DnatCsum2Pop r).head ≤ (PXdpL4DnatCsum2Pop r).tail ∧ r.head ≤ (PXdpL4DnatCsum2Pop r).head

end Autoprize
