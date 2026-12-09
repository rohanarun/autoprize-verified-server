namespace Autoprize

def PWalAriesUndo8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalAriesUndo8Finish s e ∧ PWalAriesUndo8Finish s e - s + s = PWalAriesUndo8Finish s e

end Autoprize
