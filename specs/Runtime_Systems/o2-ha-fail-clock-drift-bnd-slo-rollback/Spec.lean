namespace Autoprize

def PO2HaFailClockDriftBnd6ShouldRollback (errs budget : Nat) : Bool := decide (budget < errs)

def Statement : Prop :=
  ∀ e b : Nat, b < e → PO2HaFailClockDriftBnd6ShouldRollback e b = true

end Autoprize
