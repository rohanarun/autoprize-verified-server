namespace Autoprize

def PRwlockWriterExcl9Slot (now delay : Nat) : Nat := (now + delay) % 64

def Statement : Prop :=
  ∀ now delay : Nat, PRwlockWriterExcl9Slot now delay < 64

end Autoprize
