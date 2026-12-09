namespace Autoprize

def PEcdsaP256Rfc69796ValidHints (ones : Nat) : Bool := decide (ones ≤ 32)

def Statement : Prop :=
  ∀ a b : Nat, PEcdsaP256Rfc69796ValidHints (a + b) = true →
    PEcdsaP256Rfc69796ValidHints a = true ∧ PEcdsaP256Rfc69796ValidHints b = true

end Autoprize
