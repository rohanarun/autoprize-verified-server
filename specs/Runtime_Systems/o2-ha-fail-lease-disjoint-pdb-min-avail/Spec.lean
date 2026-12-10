namespace Autoprize

def PO2HaFailLeaseDisjoint3CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailLeaseDisjoint3CanEvict r m = true → m ≤ r - 1

end Autoprize
