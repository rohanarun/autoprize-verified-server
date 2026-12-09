namespace Autoprize

def PEcdsaP384Lows5Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PEcdsaP384Lows5Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PEcdsaP384Lows5Climb h idx = 0

end Autoprize
