namespace Autoprize

def PCtMontgomerySwap5Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PCtMontgomerySwap5Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PCtMontgomerySwap5Climb h idx = 0

end Autoprize
