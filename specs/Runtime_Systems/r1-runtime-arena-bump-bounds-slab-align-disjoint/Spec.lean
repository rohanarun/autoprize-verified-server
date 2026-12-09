namespace Autoprize

def PArenaBumpBounds3SlotStart (idx : Nat) : Nat := idx * 16

def Statement : Prop :=
  ∀ i j : Nat, i < j → PArenaBumpBounds3SlotStart i + 16 ≤ PArenaBumpBounds3SlotStart j

end Autoprize
