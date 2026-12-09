namespace Autoprize

def PWalFuzzyCkpt8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalFuzzyCkpt8Finish s e ∧ PWalFuzzyCkpt8Finish s e - s + s = PWalFuzzyCkpt8Finish s e

end Autoprize
