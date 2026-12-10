namespace Autoprize

def PO2HaFailSloAutoRollbk6ShouldRollback (errs budget : Nat) : Bool := decide (budget < errs)

def Statement : Prop :=
  ∀ e b : Nat, b < e → PO2HaFailSloAutoRollbk6ShouldRollback e b = true

end Autoprize
