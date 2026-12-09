namespace Autoprize

def PXdpAclTrie3SlotStart (idx : Nat) : Nat := idx * 32

def Statement : Prop :=
  ∀ i j : Nat, i < j → PXdpAclTrie3SlotStart i + 32 ≤ PXdpAclTrie3SlotStart j

end Autoprize
