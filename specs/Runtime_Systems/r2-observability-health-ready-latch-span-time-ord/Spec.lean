namespace Autoprize

def PHealthReadyLatch8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PHealthReadyLatch8Finish s e ∧ PHealthReadyLatch8Finish s e - s + s = PHealthReadyLatch8Finish s e

end Autoprize
