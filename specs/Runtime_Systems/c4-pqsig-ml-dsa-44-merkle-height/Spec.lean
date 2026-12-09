namespace Autoprize

def PMlDsa445Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PMlDsa445Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PMlDsa445Climb h idx = 0

end Autoprize
