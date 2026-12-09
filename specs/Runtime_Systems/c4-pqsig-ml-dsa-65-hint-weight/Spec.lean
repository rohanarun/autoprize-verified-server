namespace Autoprize

def PMlDsa656ValidHints (ones : Nat) : Bool := decide (ones ≤ 6)

def Statement : Prop :=
  ∀ a b : Nat, PMlDsa656ValidHints (a + b) = true →
    PMlDsa656ValidHints a = true ∧ PMlDsa656ValidHints b = true

end Autoprize
