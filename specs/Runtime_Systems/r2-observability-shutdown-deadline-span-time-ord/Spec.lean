namespace Autoprize

def PShutdownDeadline8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PShutdownDeadline8Finish s e ∧ PShutdownDeadline8Finish s e - s + s = PShutdownDeadline8Finish s e

end Autoprize
