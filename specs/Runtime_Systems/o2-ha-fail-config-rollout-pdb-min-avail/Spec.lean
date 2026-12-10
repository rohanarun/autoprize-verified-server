namespace Autoprize

def PO2HaFailConfigRollout3CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailConfigRollout3CanEvict r m = true → m ≤ r - 1

end Autoprize
