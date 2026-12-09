namespace Autoprize

def PHealthLiveBudget8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PHealthLiveBudget8Finish s e ∧ PHealthLiveBudget8Finish s e - s + s = PHealthLiveBudget8Finish s e

end Autoprize
