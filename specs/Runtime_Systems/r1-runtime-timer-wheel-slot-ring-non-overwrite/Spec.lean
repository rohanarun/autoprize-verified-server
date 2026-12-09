namespace Autoprize

structure PTimerWheelSlot1Ring where
  head : Nat
  tail : Nat

def PTimerWheelSlot1Push (r : PTimerWheelSlot1Ring) : PTimerWheelSlot1Ring :=
  if r.tail - r.head < 4096 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PTimerWheelSlot1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 4096 →
    (PTimerWheelSlot1Push r).head ≤ (PTimerWheelSlot1Push r).tail ∧
    (PTimerWheelSlot1Push r).tail - (PTimerWheelSlot1Push r).head ≤ 4096

end Autoprize
