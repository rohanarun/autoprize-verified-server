namespace Autoprize

def PO1SupplyLockfileHash4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyLockfileHash4CanExport false a = false

end Autoprize
