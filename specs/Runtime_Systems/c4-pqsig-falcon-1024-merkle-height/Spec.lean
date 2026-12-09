namespace Autoprize

def PFalcon10245Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PFalcon10245Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PFalcon10245Climb h idx = 0

end Autoprize
