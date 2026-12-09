namespace Autoprize

def PWgReplay20489Slot (now delay : Nat) : Nat := (now + delay) % 2048

def Statement : Prop :=
  ∀ now delay : Nat, PWgReplay20489Slot now delay < 2048

end Autoprize
