namespace Autoprize

def PEbpfPktBounds3SlotStart (idx : Nat) : Nat := idx * 14

def Statement : Prop :=
  ∀ i j : Nat, i < j → PEbpfPktBounds3SlotStart i + 14 ≤ PEbpfPktBounds3SlotStart j

end Autoprize
