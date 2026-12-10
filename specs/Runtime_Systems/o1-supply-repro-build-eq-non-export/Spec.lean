namespace Autoprize

def PO1SupplyReproBuildEq4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyReproBuildEq4CanExport false a = false

end Autoprize
