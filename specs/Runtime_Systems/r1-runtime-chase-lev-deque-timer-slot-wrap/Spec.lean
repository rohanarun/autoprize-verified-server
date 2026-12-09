namespace Autoprize

def PChaseLevDeque9Slot (now delay : Nat) : Nat := (now + delay) % 2048

def Statement : Prop :=
  ∀ now delay : Nat, PChaseLevDeque9Slot now delay < 2048

end Autoprize
