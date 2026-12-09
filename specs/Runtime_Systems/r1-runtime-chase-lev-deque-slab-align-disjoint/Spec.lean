namespace Autoprize

def PChaseLevDeque3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PChaseLevDeque3SlotStart i + 1 ≤ PChaseLevDeque3SlotStart j

end Autoprize
