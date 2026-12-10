namespace Autoprize

def PO2HaFailCanaryWeightSum8Healthy (cells failed : Nat) : Nat := cells - failed

def Statement : Prop :=
  ∀ k : Nat, 1 ≤ k → PO2HaFailCanaryWeightSum8Healthy k 1 + 1 = k

end Autoprize
