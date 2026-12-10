namespace Autoprize

def PO2HaFailDnsTtlConverge3CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailDnsTtlConverge3CanEvict r m = true → m ≤ r - 1

end Autoprize
