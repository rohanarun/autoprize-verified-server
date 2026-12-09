namespace Autoprize

def PEbpfLoopBound3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PEbpfLoopBound3SlotStart i + 1 ≤ PEbpfLoopBound3SlotStart j

end Autoprize
