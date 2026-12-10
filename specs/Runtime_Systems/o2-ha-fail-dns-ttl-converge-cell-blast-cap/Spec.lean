namespace Autoprize

def PO2HaFailDnsTtlConverge8Healthy (cells failed : Nat) : Nat := cells - failed

def Statement : Prop :=
  ∀ k : Nat, 1 ≤ k → PO2HaFailDnsTtlConverge8Healthy k 1 + 1 = k

end Autoprize
