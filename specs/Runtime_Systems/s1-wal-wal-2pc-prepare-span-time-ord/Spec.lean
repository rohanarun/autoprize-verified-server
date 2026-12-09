namespace Autoprize

def PWal2pcPrepare8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWal2pcPrepare8Finish s e ∧ PWal2pcPrepare8Finish s e - s + s = PWal2pcPrepare8Finish s e

end Autoprize
