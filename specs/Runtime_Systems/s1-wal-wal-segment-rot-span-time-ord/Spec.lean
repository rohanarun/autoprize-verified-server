namespace Autoprize

def PWalSegmentRot8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalSegmentRot8Finish s e ∧ PWalSegmentRot8Finish s e - s + s = PWalSegmentRot8Finish s e

end Autoprize
