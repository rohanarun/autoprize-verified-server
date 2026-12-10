namespace Autoprize

def PO1SupplyCertAutoRenew4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyCertAutoRenew4CanExport false a = false

end Autoprize
