namespace Autoprize

def PPromCounterMono8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PPromCounterMono8Finish s e ∧ PPromCounterMono8Finish s e - s + s = PPromCounterMono8Finish s e

end Autoprize
