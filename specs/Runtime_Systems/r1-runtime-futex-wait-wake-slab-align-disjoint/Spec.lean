namespace Autoprize

def PFutexWaitWake3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PFutexWaitWake3SlotStart i + 1 ≤ PFutexWaitWake3SlotStart j

end Autoprize
