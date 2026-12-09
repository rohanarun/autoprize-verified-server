namespace Autoprize

structure PXdpAclTrie1Ring where
  head : Nat
  tail : Nat

def PXdpAclTrie1Push (r : PXdpAclTrie1Ring) : PXdpAclTrie1Ring :=
  if r.tail - r.head < 1024 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PXdpAclTrie1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1024 →
    (PXdpAclTrie1Push r).head ≤ (PXdpAclTrie1Push r).tail ∧
    (PXdpAclTrie1Push r).tail - (PXdpAclTrie1Push r).head ≤ 1024

end Autoprize
