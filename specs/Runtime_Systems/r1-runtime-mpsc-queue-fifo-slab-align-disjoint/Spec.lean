namespace Autoprize

def PMpscQueueFifo3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PMpscQueueFifo3SlotStart i + 1 ≤ PMpscQueueFifo3SlotStart j

end Autoprize
