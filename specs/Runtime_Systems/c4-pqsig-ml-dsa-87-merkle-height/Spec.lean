namespace Autoprize

def PMlDsa875Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PMlDsa875Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PMlDsa875Climb h idx = 0

end Autoprize
