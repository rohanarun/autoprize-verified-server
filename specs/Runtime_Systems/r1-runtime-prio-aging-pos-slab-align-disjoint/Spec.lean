namespace Autoprize

def PPrioAgingPos3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PPrioAgingPos3SlotStart i + 1 ≤ PPrioAgingPos3SlotStart j

end Autoprize
