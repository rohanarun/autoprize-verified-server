namespace Autoprize

def PWalDoublewriteBuf8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalDoublewriteBuf8Finish s e ∧ PWalDoublewriteBuf8Finish s e - s + s = PWalDoublewriteBuf8Finish s e

end Autoprize
