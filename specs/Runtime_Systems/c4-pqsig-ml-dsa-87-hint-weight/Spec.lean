namespace Autoprize

def PMlDsa876ValidHints (ones : Nat) : Bool := decide (ones ≤ 8)

def Statement : Prop :=
  ∀ a b : Nat, PMlDsa876ValidHints (a + b) = true →
    PMlDsa876ValidHints a = true ∧ PMlDsa876ValidHints b = true

end Autoprize
