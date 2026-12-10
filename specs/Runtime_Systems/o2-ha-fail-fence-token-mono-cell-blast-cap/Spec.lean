namespace Autoprize

def PO2HaFailFenceTokenMono8Healthy (cells failed : Nat) : Nat := cells - failed

def Statement : Prop :=
  ∀ k : Nat, 1 ≤ k → PO2HaFailFenceTokenMono8Healthy k 1 + 1 = k

end Autoprize
