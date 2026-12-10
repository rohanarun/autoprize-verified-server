namespace Autoprize

def PO1SupplySigstoreRekor4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplySigstoreRekor4CanExport false a = false

end Autoprize
