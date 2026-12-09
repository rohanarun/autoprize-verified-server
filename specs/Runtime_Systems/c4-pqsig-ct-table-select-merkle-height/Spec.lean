namespace Autoprize

def PCtTableSelect5Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PCtTableSelect5Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PCtTableSelect5Climb h idx = 0

end Autoprize
