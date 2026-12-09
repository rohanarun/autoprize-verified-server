namespace Autoprize

def PRefcountZeroFree3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PRefcountZeroFree3SlotStart i + 1 ≤ PRefcountZeroFree3SlotStart j

end Autoprize
