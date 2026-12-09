namespace Autoprize

def PFalcon10246ValidHints (ones : Nat) : Bool := decide (ones ≤ 1024)

def Statement : Prop :=
  ∀ a b : Nat, PFalcon10246ValidHints (a + b) = true →
    PFalcon10246ValidHints a = true ∧ PFalcon10246ValidHints b = true

end Autoprize
