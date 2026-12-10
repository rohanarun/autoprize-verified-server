namespace Autoprize

def PO2HaFailSplitBrainQuor3CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailSplitBrainQuor3CanEvict r m = true → m ≤ r - 1

end Autoprize
