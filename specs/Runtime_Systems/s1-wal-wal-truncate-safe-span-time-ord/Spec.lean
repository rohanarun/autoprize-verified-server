namespace Autoprize

def PWalTruncateSafe8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalTruncateSafe8Finish s e ∧ PWalTruncateSafe8Finish s e - s + s = PWalTruncateSafe8Finish s e

end Autoprize
