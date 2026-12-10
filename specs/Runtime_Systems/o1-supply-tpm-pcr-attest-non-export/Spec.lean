namespace Autoprize

def PO1SupplyTpmPcrAttest4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyTpmPcrAttest4CanExport false a = false

end Autoprize
