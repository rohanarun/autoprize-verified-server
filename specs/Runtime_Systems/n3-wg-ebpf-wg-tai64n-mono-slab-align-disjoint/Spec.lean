namespace Autoprize

def PWgTai64nMono3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PWgTai64nMono3SlotStart i + 1 ≤ PWgTai64nMono3SlotStart j

end Autoprize
