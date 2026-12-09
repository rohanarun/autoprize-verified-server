namespace Autoprize

def PXdpL4DnatCsum9Slot (now delay : Nat) : Nat := (now + delay) % 1500

def Statement : Prop :=
  ∀ now delay : Nat, PXdpL4DnatCsum9Slot now delay < 1500

end Autoprize
