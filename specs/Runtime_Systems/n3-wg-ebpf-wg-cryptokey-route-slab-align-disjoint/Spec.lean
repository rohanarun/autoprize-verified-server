namespace Autoprize

def PWgCryptokeyRoute3SlotStart (idx : Nat) : Nat := idx * 32

def Statement : Prop :=
  ∀ i j : Nat, i < j → PWgCryptokeyRoute3SlotStart i + 32 ≤ PWgCryptokeyRoute3SlotStart j

end Autoprize
