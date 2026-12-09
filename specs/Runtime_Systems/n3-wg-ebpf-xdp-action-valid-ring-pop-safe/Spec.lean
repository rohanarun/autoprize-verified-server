namespace Autoprize

structure PXdpActionValid2Ring where
  head : Nat
  tail : Nat

def PXdpActionValid2Pop (r : PXdpActionValid2Ring) : PXdpActionValid2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PXdpActionValid2Ring, r.head ≤ r.tail →
    (PXdpActionValid2Pop r).head ≤ (PXdpActionValid2Pop r).tail ∧ r.head ≤ (PXdpActionValid2Pop r).head

end Autoprize
