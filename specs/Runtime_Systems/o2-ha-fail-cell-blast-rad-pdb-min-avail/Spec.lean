namespace Autoprize

def PO2HaFailCellBlastRad3CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailCellBlastRad3CanEvict r m = true → m ≤ r - 1

end Autoprize
