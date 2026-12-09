namespace Autoprize

def PSeqlockEvenRead3SlotStart (idx : Nat) : Nat := idx * 2

def Statement : Prop :=
  ∀ i j : Nat, i < j → PSeqlockEvenRead3SlotStart i + 2 ≤ PSeqlockEvenRead3SlotStart j

end Autoprize
