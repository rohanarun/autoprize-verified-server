namespace Autoprize

def PSlhDsa256s6ValidHints (ones : Nat) : Bool := decide (ones ≤ 8)

def Statement : Prop :=
  ∀ a b : Nat, PSlhDsa256s6ValidHints (a + b) = true →
    PSlhDsa256s6ValidHints a = true ∧ PSlhDsa256s6ValidHints b = true

end Autoprize
