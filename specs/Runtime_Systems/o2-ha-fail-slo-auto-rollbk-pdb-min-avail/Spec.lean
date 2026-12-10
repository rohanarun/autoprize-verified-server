namespace Autoprize

def PO2HaFailSloAutoRollbk3CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailSloAutoRollbk3CanEvict r m = true → m ≤ r - 1

end Autoprize
