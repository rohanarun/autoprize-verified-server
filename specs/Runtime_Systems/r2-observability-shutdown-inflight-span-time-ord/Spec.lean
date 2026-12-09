namespace Autoprize

def PShutdownInflight8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PShutdownInflight8Finish s e ∧ PShutdownInflight8Finish s e - s + s = PShutdownInflight8Finish s e

end Autoprize
