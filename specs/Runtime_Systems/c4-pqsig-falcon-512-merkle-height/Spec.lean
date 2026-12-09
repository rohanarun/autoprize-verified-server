namespace Autoprize

def PFalcon5125Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PFalcon5125Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PFalcon5125Climb h idx = 0

end Autoprize
