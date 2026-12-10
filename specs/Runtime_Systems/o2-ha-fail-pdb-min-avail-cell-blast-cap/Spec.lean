namespace Autoprize

def PO2HaFailPdbMinAvail8Healthy (cells failed : Nat) : Nat := cells - failed

def Statement : Prop :=
  ∀ k : Nat, 1 ≤ k → PO2HaFailPdbMinAvail8Healthy k 1 + 1 = k

end Autoprize
