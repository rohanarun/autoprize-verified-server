namespace Autoprize

def PWalEncryptIvLsn8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalEncryptIvLsn8Finish s e ∧ PWalEncryptIvLsn8Finish s e - s + s = PWalEncryptIvLsn8Finish s e

end Autoprize
