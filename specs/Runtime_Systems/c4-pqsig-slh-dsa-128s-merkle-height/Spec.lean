namespace Autoprize

def PSlhDsa128s5Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PSlhDsa128s5Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PSlhDsa128s5Climb h idx = 0

end Autoprize
