namespace Autoprize

def PIouringSqWrap3SlotStart (idx : Nat) : Nat := idx * 64

def Statement : Prop :=
  ∀ i j : Nat, i < j → PIouringSqWrap3SlotStart i + 64 ≤ PIouringSqWrap3SlotStart j

end Autoprize
