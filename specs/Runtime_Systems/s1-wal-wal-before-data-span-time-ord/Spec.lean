namespace Autoprize

def PWalBeforeData8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalBeforeData8Finish s e ∧ PWalBeforeData8Finish s e - s + s = PWalBeforeData8Finish s e

end Autoprize
