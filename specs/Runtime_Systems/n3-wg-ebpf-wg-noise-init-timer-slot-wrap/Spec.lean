namespace Autoprize

def PWgNoiseInit9Slot (now delay : Nat) : Nat := (now + delay) % 148

def Statement : Prop :=
  ∀ now delay : Nat, PWgNoiseInit9Slot now delay < 148

end Autoprize
