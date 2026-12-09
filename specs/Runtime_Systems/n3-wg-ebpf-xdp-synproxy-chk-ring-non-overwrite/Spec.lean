namespace Autoprize

structure PXdpSynproxyChk1Ring where
  head : Nat
  tail : Nat

def PXdpSynproxyChk1Push (r : PXdpSynproxyChk1Ring) : PXdpSynproxyChk1Ring :=
  if r.tail - r.head < 1500 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PXdpSynproxyChk1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1500 →
    (PXdpSynproxyChk1Push r).head ≤ (PXdpSynproxyChk1Push r).tail ∧
    (PXdpSynproxyChk1Push r).tail - (PXdpSynproxyChk1Push r).head ≤ 1500

end Autoprize
