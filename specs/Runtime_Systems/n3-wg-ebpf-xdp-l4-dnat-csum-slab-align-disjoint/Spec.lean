namespace Autoprize

def PXdpL4DnatCsum3SlotStart (idx : Nat) : Nat := idx * 40

def Statement : Prop :=
  ∀ i j : Nat, i < j → PXdpL4DnatCsum3SlotStart i + 40 ≤ PXdpL4DnatCsum3SlotStart j

end Autoprize
