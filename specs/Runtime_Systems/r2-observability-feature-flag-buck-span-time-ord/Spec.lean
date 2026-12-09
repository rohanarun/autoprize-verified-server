namespace Autoprize

def PFeatureFlagBuck8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PFeatureFlagBuck8Finish s e ∧ PFeatureFlagBuck8Finish s e - s + s = PFeatureFlagBuck8Finish s e

end Autoprize
