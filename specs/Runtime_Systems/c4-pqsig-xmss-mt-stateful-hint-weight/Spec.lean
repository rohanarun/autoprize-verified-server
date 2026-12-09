namespace Autoprize

def PXmssMtStateful6ValidHints (ones : Nat) : Bool := decide (ones ≤ 12)

def Statement : Prop :=
  ∀ a b : Nat, PXmssMtStateful6ValidHints (a + b) = true →
    PXmssMtStateful6ValidHints a = true ∧ PXmssMtStateful6ValidHints b = true

end Autoprize
