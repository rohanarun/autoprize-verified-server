namespace Autoprize

def PXdpL4DnatCsum8WriteEnd (v : Nat) : Nat := (v + 1) + 1

def Statement : Prop :=
  ∀ v : Nat, v % 2 = 0 →
    (v + 1) % 2 = 1 ∧ PXdpL4DnatCsum8WriteEnd v % 2 = 0 ∧ v < PXdpL4DnatCsum8WriteEnd v

end Autoprize
