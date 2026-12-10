namespace Autoprize

def PO1SupplySshCaShortttl4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplySshCaShortttl4CanExport false a = false

end Autoprize
