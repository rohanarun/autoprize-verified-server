namespace Autoprize

def PWalSubtxSavepoint8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalSubtxSavepoint8Finish s e ∧ PWalSubtxSavepoint8Finish s e - s + s = PWalSubtxSavepoint8Finish s e

end Autoprize
