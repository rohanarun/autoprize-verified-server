namespace Autoprize

def PO1SupplyHsmDualCtrl4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyHsmDualCtrl4CanExport false a = false

end Autoprize
