namespace Autoprize

def PWalCompZstdFrame8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalCompZstdFrame8Finish s e ∧ PWalCompZstdFrame8Finish s e - s + s = PWalCompZstdFrame8Finish s e

end Autoprize
