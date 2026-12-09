namespace Autoprize

def PWalAriesRedo8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalAriesRedo8Finish s e ∧ PWalAriesRedo8Finish s e - s + s = PWalAriesRedo8Finish s e

end Autoprize
