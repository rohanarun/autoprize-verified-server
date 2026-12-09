namespace Autoprize

def PStructConcCancel9Slot (now delay : Nat) : Nat := (now + delay) % 256

def Statement : Prop :=
  ∀ now delay : Nat, PStructConcCancel9Slot now delay < 256

end Autoprize
