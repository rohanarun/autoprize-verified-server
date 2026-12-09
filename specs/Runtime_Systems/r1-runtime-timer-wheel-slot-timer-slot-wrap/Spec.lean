namespace Autoprize

def PTimerWheelSlot9Slot (now delay : Nat) : Nat := (now + delay) % 4096

def Statement : Prop :=
  ∀ now delay : Nat, PTimerWheelSlot9Slot now delay < 4096

end Autoprize
