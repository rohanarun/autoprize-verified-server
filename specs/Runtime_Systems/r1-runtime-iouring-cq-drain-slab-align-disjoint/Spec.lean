namespace Autoprize

def PIouringCqDrain3SlotStart (idx : Nat) : Nat := idx * 64

def Statement : Prop :=
  ∀ i j : Nat, i < j → PIouringCqDrain3SlotStart i + 64 ≤ PIouringCqDrain3SlotStart j

end Autoprize
