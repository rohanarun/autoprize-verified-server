namespace Autoprize

def PO1SupplyDualKeyOverlap4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyDualKeyOverlap4CanExport false a = false

end Autoprize
