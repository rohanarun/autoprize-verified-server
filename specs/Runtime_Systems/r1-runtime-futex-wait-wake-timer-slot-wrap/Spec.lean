namespace Autoprize

def PFutexWaitWake9Slot (now delay : Nat) : Nat := (now + delay) % 256

def Statement : Prop :=
  ∀ now delay : Nat, PFutexWaitWake9Slot now delay < 256

end Autoprize
