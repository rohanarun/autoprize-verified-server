namespace Autoprize

def PSlhDsa192s6ValidHints (ones : Nat) : Bool := decide (ones ≤ 7)

def Statement : Prop :=
  ∀ a b : Nat, PSlhDsa192s6ValidHints (a + b) = true →
    PSlhDsa192s6ValidHints a = true ∧ PSlhDsa192s6ValidHints b = true

end Autoprize
