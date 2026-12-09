namespace Autoprize

def PSlabAlignDisjoint3SlotStart (idx : Nat) : Nat := idx * 64

def Statement : Prop :=
  ∀ i j : Nat, i < j → PSlabAlignDisjoint3SlotStart i + 64 ≤ PSlabAlignDisjoint3SlotStart j

end Autoprize
