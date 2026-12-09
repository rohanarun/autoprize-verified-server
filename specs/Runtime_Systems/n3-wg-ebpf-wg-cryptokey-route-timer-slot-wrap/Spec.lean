namespace Autoprize

def PWgCryptokeyRoute9Slot (now delay : Nat) : Nat := (now + delay) % 256

def Statement : Prop :=
  ∀ now delay : Nat, PWgCryptokeyRoute9Slot now delay < 256

end Autoprize
