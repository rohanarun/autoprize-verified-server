namespace Autoprize

structure PXdpAclTrie2Ring where
  head : Nat
  tail : Nat

def PXdpAclTrie2Pop (r : PXdpAclTrie2Ring) : PXdpAclTrie2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PXdpAclTrie2Ring, r.head ≤ r.tail →
    (PXdpAclTrie2Pop r).head ≤ (PXdpAclTrie2Pop r).tail ∧ r.head ≤ (PXdpAclTrie2Pop r).head

end Autoprize
