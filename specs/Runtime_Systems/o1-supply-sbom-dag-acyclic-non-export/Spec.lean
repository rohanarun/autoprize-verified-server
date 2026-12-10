namespace Autoprize

def PO1SupplySbomDagAcyclic4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplySbomDagAcyclic4CanExport false a = false

end Autoprize
