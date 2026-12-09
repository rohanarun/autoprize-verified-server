namespace Autoprize

structure PTimerWheelSlot2Ring where
  head : Nat
  tail : Nat

def PTimerWheelSlot2Pop (r : PTimerWheelSlot2Ring) : PTimerWheelSlot2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PTimerWheelSlot2Ring, r.head ≤ r.tail →
    (PTimerWheelSlot2Pop r).head ≤ (PTimerWheelSlot2Pop r).tail ∧ r.head ≤ (PTimerWheelSlot2Pop r).head

end Autoprize
