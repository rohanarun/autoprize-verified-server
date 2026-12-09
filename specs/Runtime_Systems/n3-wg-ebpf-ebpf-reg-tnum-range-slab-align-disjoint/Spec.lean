namespace Autoprize

def PEbpfRegTnumRange3SlotStart (idx : Nat) : Nat := idx * 8

def Statement : Prop :=
  ∀ i j : Nat, i < j → PEbpfRegTnumRange3SlotStart i + 8 ≤ PEbpfRegTnumRange3SlotStart j

end Autoprize
