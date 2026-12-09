namespace Autoprize

def PLmsHssOts6ValidHints (ones : Nat) : Bool := decide (ones ≤ 8)

def Statement : Prop :=
  ∀ a b : Nat, PLmsHssOts6ValidHints (a + b) = true →
    PLmsHssOts6ValidHints a = true ∧ PLmsHssOts6ValidHints b = true

end Autoprize
