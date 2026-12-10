namespace Autoprize

def PO2HaFailActiveActiveCr3CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailActiveActiveCr3CanEvict r m = true → m ≤ r - 1

end Autoprize
