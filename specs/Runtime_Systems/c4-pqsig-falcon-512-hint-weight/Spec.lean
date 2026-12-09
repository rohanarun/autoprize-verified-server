namespace Autoprize

def PFalcon5126ValidHints (ones : Nat) : Bool := decide (ones ≤ 512)

def Statement : Prop :=
  ∀ a b : Nat, PFalcon5126ValidHints (a + b) = true →
    PFalcon5126ValidHints a = true ∧ PFalcon5126ValidHints b = true

end Autoprize
