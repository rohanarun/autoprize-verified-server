namespace Autoprize

def PO1SupplySecretLeaseTtl4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplySecretLeaseTtl4CanExport false a = false

end Autoprize
