namespace Autoprize

def PXdpActionValid9Slot (now delay : Nat) : Nat := (now + delay) % 1500

def Statement : Prop :=
  ∀ now delay : Nat, PXdpActionValid9Slot now delay < 1500

end Autoprize
