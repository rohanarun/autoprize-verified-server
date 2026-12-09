namespace Autoprize

def PCtMemcmp6ValidHints (ones : Nat) : Bool := decide (ones ≤ 1)

def Statement : Prop :=
  ∀ a b : Nat, PCtMemcmp6ValidHints (a + b) = true →
    PCtMemcmp6ValidHints a = true ∧ PCtMemcmp6ValidHints b = true

end Autoprize
