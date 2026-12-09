namespace Autoprize

def PBackpressureSem9Slot (now delay : Nat) : Nat := (now + delay) % 512

def Statement : Prop :=
  ∀ now delay : Nat, PBackpressureSem9Slot now delay < 512

end Autoprize
