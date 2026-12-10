namespace Autoprize

def PO1SupplySlsaDigestPin4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplySlsaDigestPin4CanExport false a = false

end Autoprize
