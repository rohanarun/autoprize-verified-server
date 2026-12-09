namespace Autoprize

def PSpanTimestampOrd8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PSpanTimestampOrd8Finish s e ∧ PSpanTimestampOrd8Finish s e - s + s = PSpanTimestampOrd8Finish s e

end Autoprize
