namespace Autoprize

def PWgRekeyAfterMsg3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PWgRekeyAfterMsg3SlotStart i + 1 ≤ PWgRekeyAfterMsg3SlotStart j

end Autoprize
