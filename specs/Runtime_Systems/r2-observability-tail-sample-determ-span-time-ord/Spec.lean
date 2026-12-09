namespace Autoprize

def PTailSampleDeterm8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PTailSampleDeterm8Finish s e ∧ PTailSampleDeterm8Finish s e - s + s = PTailSampleDeterm8Finish s e

end Autoprize
