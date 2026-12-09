namespace Autoprize

structure PXdpSynproxyChk2Ring where
  head : Nat
  tail : Nat

def PXdpSynproxyChk2Pop (r : PXdpSynproxyChk2Ring) : PXdpSynproxyChk2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PXdpSynproxyChk2Ring, r.head ≤ r.tail →
    (PXdpSynproxyChk2Pop r).head ≤ (PXdpSynproxyChk2Pop r).tail ∧ r.head ≤ (PXdpSynproxyChk2Pop r).head

end Autoprize
