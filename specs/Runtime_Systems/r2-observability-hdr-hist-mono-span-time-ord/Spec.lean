namespace Autoprize

def PHdrHistMono8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PHdrHistMono8Finish s e ∧ PHdrHistMono8Finish s e - s + s = PHdrHistMono8Finish s e

end Autoprize
