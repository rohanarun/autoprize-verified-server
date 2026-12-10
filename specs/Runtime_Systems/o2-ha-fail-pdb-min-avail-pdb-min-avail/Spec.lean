namespace Autoprize

def PO2HaFailPdbMinAvail3CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailPdbMinAvail3CanEvict r m = true → m ≤ r - 1

end Autoprize
