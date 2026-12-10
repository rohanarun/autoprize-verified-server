namespace Autoprize

def PO1SupplyOciImgVerify4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyOciImgVerify4CanExport false a = false

end Autoprize
