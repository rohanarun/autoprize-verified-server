namespace Autoprize

def PFdTableBounds3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PFdTableBounds3SlotStart i + 1 ≤ PFdTableBounds3SlotStart j

end Autoprize
