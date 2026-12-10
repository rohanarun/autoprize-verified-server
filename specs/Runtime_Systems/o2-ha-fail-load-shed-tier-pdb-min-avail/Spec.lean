namespace Autoprize

def PO2HaFailLoadShedTier3CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailLoadShedTier3CanEvict r m = true → m ≤ r - 1

end Autoprize
