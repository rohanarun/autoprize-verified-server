namespace Autoprize

def PEbpfStack512b3SlotStart (idx : Nat) : Nat := idx * 8

def Statement : Prop :=
  ∀ i j : Nat, i < j → PEbpfStack512b3SlotStart i + 8 ≤ PEbpfStack512b3SlotStart j

end Autoprize
