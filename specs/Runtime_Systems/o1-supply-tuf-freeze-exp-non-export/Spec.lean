namespace Autoprize

def PO1SupplyTufFreezeExp4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyTufFreezeExp4CanExport false a = false

end Autoprize
