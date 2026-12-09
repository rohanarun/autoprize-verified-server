namespace Autoprize

def PCtMontgomerySwap6ValidHints (ones : Nat) : Bool := decide (ones ≤ 2)

def Statement : Prop :=
  ∀ a b : Nat, PCtMontgomerySwap6ValidHints (a + b) = true →
    PCtMontgomerySwap6ValidHints a = true ∧ PCtMontgomerySwap6ValidHints b = true

end Autoprize
