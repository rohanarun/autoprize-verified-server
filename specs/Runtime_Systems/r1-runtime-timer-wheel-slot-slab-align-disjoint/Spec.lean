namespace Autoprize

def PTimerWheelSlot3SlotStart (idx : Nat) : Nat := idx * 16

def Statement : Prop :=
  ∀ i j : Nat, i < j → PTimerWheelSlot3SlotStart i + 16 ≤ PTimerWheelSlot3SlotStart j

end Autoprize
