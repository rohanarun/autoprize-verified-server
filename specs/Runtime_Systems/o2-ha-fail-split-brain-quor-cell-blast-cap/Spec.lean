namespace Autoprize

def PO2HaFailSplitBrainQuor8Healthy (cells failed : Nat) : Nat := cells - failed

def Statement : Prop :=
  ∀ k : Nat, 1 ≤ k → PO2HaFailSplitBrainQuor8Healthy k 1 + 1 = k

end Autoprize
