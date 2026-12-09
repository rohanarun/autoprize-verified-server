namespace Autoprize

def PXdpActionValid3SlotStart (idx : Nat) : Nat := idx * 14

def Statement : Prop :=
  ∀ i j : Nat, i < j → PXdpActionValid3SlotStart i + 14 ≤ PXdpActionValid3SlotStart j

end Autoprize
