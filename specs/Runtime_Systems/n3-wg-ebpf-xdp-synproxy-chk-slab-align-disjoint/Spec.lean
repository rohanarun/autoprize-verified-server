namespace Autoprize

def PXdpSynproxyChk3SlotStart (idx : Nat) : Nat := idx * 54

def Statement : Prop :=
  ∀ i j : Nat, i < j → PXdpSynproxyChk3SlotStart i + 54 ≤ PXdpSynproxyChk3SlotStart j

end Autoprize
