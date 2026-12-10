namespace Autoprize

def PO2HaFailChaosFaultSafe3CanEvict (ready minAvail : Nat) : Bool := decide (minAvail < ready)

def Statement : Prop :=
  ∀ r m : Nat, PO2HaFailChaosFaultSafe3CanEvict r m = true → m ≤ r - 1

end Autoprize
