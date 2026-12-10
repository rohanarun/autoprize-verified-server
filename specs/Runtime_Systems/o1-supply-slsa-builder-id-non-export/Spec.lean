namespace Autoprize

def PO1SupplySlsaBuilderId4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplySlsaBuilderId4CanExport false a = false

end Autoprize
