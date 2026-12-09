namespace Autoprize

def PWgNoiseResp9Slot (now delay : Nat) : Nat := (now + delay) % 92

def Statement : Prop :=
  ∀ now delay : Nat, PWgNoiseResp9Slot now delay < 92

end Autoprize
