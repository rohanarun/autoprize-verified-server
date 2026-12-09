namespace Autoprize

def PW3cTracestateCap8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PW3cTracestateCap8Finish s e ∧ PW3cTracestateCap8Finish s e - s + s = PW3cTracestateCap8Finish s e

end Autoprize
