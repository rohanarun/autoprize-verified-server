namespace Autoprize

def PStackCanaryGuard3SlotStart (idx : Nat) : Nat := idx * 4096

def Statement : Prop :=
  ∀ i j : Nat, i < j → PStackCanaryGuard3SlotStart i + 4096 ≤ PStackCanaryGuard3SlotStart j

end Autoprize
