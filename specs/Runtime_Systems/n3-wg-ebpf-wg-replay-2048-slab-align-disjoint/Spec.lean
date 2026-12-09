namespace Autoprize

def PWgReplay20483SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PWgReplay20483SlotStart i + 1 ≤ PWgReplay20483SlotStart j

end Autoprize
