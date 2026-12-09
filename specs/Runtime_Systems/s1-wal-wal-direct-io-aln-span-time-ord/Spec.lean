namespace Autoprize

def PWalDirectIoAln8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalDirectIoAln8Finish s e ∧ PWalDirectIoAln8Finish s e - s + s = PWalDirectIoAln8Finish s e

end Autoprize
