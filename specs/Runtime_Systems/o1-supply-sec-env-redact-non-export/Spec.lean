namespace Autoprize

def PO1SupplySecEnvRedact4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplySecEnvRedact4CanExport false a = false

end Autoprize
