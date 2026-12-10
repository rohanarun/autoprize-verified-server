namespace Autoprize

def PO2HaFailShardRebalQuor8Healthy (cells failed : Nat) : Nat := cells - failed

def Statement : Prop :=
  ∀ k : Nat, 1 ≤ k → PO2HaFailShardRebalQuor8Healthy k 1 + 1 = k

end Autoprize
