namespace Autoprize

def PO2HaFailRpoLagBound3CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailRpoLagBound3CanEvict r m = true → m ≤ r - 1

end Autoprize
