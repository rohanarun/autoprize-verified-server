namespace Autoprize

def PW3cTraceparent8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PW3cTraceparent8Finish s e ∧ PW3cTraceparent8Finish s e - s + s = PW3cTraceparent8Finish s e

end Autoprize
