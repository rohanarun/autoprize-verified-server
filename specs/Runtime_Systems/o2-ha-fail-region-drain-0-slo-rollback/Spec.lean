namespace Autoprize

def PO2HaFailRegionDrain06ShouldRollback (errs budget : Nat) : Bool := decide (budget < errs)

def Statement : Prop :=
  ∀ e b : Nat, b < e → PO2HaFailRegionDrain06ShouldRollback e b = true

end Autoprize
