namespace Autoprize

def PStructConcCancel3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PStructConcCancel3SlotStart i + 1 ≤ PStructConcCancel3SlotStart j

end Autoprize
