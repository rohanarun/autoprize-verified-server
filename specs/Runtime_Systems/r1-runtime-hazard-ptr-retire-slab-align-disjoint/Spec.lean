namespace Autoprize

def PHazardPtrRetire3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PHazardPtrRetire3SlotStart i + 1 ≤ PHazardPtrRetire3SlotStart j

end Autoprize
