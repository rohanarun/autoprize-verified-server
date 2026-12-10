namespace Autoprize

def PO2HaFailDrDrillRpo6ShouldRollback (errs budget : Nat) : Bool := decide (budget < errs)

def Statement : Prop :=
  ∀ e b : Nat, b < e → PO2HaFailDrDrillRpo6ShouldRollback e b = true

end Autoprize
