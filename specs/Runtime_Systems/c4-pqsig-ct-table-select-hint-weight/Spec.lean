namespace Autoprize

def PCtTableSelect6ValidHints (ones : Nat) : Bool := decide (ones ≤ 4)

def Statement : Prop :=
  ∀ a b : Nat, PCtTableSelect6ValidHints (a + b) = true →
    PCtTableSelect6ValidHints a = true ∧ PCtTableSelect6ValidHints b = true

end Autoprize
