namespace Autoprize

def PRwlockWriterExcl3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PRwlockWriterExcl3SlotStart i + 1 ≤ PRwlockWriterExcl3SlotStart j

end Autoprize
