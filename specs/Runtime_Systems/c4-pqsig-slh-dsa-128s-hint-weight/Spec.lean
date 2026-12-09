namespace Autoprize

def PSlhDsa128s6ValidHints (ones : Nat) : Bool := decide (ones ≤ 7)

def Statement : Prop :=
  ∀ a b : Nat, PSlhDsa128s6ValidHints (a + b) = true →
    PSlhDsa128s6ValidHints a = true ∧ PSlhDsa128s6ValidHints b = true

end Autoprize
