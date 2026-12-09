namespace Autoprize

def PEcdsaP384Lows6ValidHints (ones : Nat) : Bool := decide (ones ≤ 48)

def Statement : Prop :=
  ∀ a b : Nat, PEcdsaP384Lows6ValidHints (a + b) = true →
    PEcdsaP384Lows6ValidHints a = true ∧ PEcdsaP384Lows6ValidHints b = true

end Autoprize
