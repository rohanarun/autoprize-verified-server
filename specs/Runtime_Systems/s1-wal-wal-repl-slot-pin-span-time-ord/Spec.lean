namespace Autoprize

def PWalReplSlotPin8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalReplSlotPin8Finish s e ∧ PWalReplSlotPin8Finish s e - s + s = PWalReplSlotPin8Finish s e

end Autoprize
