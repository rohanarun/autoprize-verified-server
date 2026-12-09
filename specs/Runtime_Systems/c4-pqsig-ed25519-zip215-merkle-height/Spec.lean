namespace Autoprize

def PEd25519Zip2155Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PEd25519Zip2155Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PEd25519Zip2155Climb h idx = 0

end Autoprize
