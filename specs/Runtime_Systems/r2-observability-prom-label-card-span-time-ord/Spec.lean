namespace Autoprize

def PPromLabelCard8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PPromLabelCard8Finish s e ∧ PPromLabelCard8Finish s e - s + s = PPromLabelCard8Finish s e

end Autoprize
