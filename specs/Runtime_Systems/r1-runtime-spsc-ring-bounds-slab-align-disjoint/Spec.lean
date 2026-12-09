namespace Autoprize

def PSpscRingBounds3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PSpscRingBounds3SlotStart i + 1 ≤ PSpscRingBounds3SlotStart j

end Autoprize
