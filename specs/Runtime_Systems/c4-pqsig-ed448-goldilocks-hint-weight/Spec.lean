namespace Autoprize

def PEd448Goldilocks6ValidHints (ones : Nat) : Bool := decide (ones ≤ 57)

def Statement : Prop :=
  ∀ a b : Nat, PEd448Goldilocks6ValidHints (a + b) = true →
    PEd448Goldilocks6ValidHints a = true ∧ PEd448Goldilocks6ValidHints b = true

end Autoprize
