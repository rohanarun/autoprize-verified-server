namespace Autoprize

def PBackpressureSem3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PBackpressureSem3SlotStart i + 1 ≤ PBackpressureSem3SlotStart j

end Autoprize
