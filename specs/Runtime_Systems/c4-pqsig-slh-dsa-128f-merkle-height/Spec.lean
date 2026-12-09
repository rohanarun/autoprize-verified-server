namespace Autoprize

def PSlhDsa128f5Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PSlhDsa128f5Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PSlhDsa128f5Climb h idx = 0

end Autoprize
