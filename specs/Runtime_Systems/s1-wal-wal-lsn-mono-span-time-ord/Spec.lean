namespace Autoprize

def PWalLsnMono8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalLsnMono8Finish s e ∧ PWalLsnMono8Finish s e - s + s = PWalLsnMono8Finish s e

end Autoprize
