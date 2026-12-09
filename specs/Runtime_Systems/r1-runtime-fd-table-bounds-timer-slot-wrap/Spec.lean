namespace Autoprize

def PFdTableBounds9Slot (now delay : Nat) : Nat := (now + delay) % 1024

def Statement : Prop :=
  ∀ now delay : Nat, PFdTableBounds9Slot now delay < 1024

end Autoprize
