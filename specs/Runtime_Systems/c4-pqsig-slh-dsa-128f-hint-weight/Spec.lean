namespace Autoprize

def PSlhDsa128f6ValidHints (ones : Nat) : Bool := decide (ones ≤ 22)

def Statement : Prop :=
  ∀ a b : Nat, PSlhDsa128f6ValidHints (a + b) = true →
    PSlhDsa128f6ValidHints a = true ∧ PSlhDsa128f6ValidHints b = true

end Autoprize
