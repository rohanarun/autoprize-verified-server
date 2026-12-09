namespace Autoprize

def PEbrGracePeriod3SlotStart (idx : Nat) : Nat := idx * 3

def Statement : Prop :=
  ∀ i j : Nat, i < j → PEbrGracePeriod3SlotStart i + 3 ≤ PEbrGracePeriod3SlotStart j

end Autoprize
