namespace Autoprize

def PO1SupplyHsmNonExport4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyHsmNonExport4CanExport false a = false

end Autoprize
