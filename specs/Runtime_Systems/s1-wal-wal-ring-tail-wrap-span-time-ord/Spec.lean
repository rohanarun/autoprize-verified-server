namespace Autoprize

def PWalRingTailWrap8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalRingTailWrap8Finish s e ∧ PWalRingTailWrap8Finish s e - s + s = PWalRingTailWrap8Finish s e

end Autoprize
