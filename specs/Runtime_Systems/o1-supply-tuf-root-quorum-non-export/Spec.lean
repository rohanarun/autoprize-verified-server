namespace Autoprize

def PO1SupplyTufRootQuorum4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyTufRootQuorum4CanExport false a = false

end Autoprize
