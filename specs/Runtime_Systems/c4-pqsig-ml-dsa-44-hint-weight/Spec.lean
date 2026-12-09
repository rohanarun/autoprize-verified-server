namespace Autoprize

def PMlDsa446ValidHints (ones : Nat) : Bool := decide (ones ≤ 4)

def Statement : Prop :=
  ∀ a b : Nat, PMlDsa446ValidHints (a + b) = true →
    PMlDsa446ValidHints a = true ∧ PMlDsa446ValidHints b = true

end Autoprize
