namespace Autoprize

def PO2HaFailRegionDrain08Healthy (cells failed : Nat) : Nat := cells - failed

def Statement : Prop :=
  ∀ k : Nat, 1 ≤ k → PO2HaFailRegionDrain08Healthy k 1 + 1 = k

end Autoprize
