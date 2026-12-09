namespace Autoprize

def PEd25519Zip2156ValidHints (ones : Nat) : Bool := decide (ones ≤ 32)

def Statement : Prop :=
  ∀ a b : Nat, PEd25519Zip2156ValidHints (a + b) = true →
    PEd25519Zip2156ValidHints a = true ∧ PEd25519Zip2156ValidHints b = true

end Autoprize
