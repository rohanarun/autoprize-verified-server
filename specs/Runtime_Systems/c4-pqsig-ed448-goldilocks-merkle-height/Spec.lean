namespace Autoprize

def PEd448Goldilocks5Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PEd448Goldilocks5Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PEd448Goldilocks5Climb h idx = 0

end Autoprize
