namespace Autoprize

def PO2HaFailRegionDrain03CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailRegionDrain03CanEvict r m = true → m ≤ r - 1

end Autoprize
