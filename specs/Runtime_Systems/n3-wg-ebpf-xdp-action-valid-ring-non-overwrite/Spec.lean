namespace Autoprize

structure PXdpActionValid1Ring where
  head : Nat
  tail : Nat

def PXdpActionValid1Push (r : PXdpActionValid1Ring) : PXdpActionValid1Ring :=
  if r.tail - r.head < 1500 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PXdpActionValid1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1500 →
    (PXdpActionValid1Push r).head ≤ (PXdpActionValid1Push r).tail ∧
    (PXdpActionValid1Push r).tail - (PXdpActionValid1Push r).head ≤ 1500

end Autoprize
