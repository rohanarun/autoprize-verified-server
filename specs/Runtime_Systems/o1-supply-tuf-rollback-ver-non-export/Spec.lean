namespace Autoprize

def PO1SupplyTufRollbackVer4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyTufRollbackVer4CanExport false a = false

end Autoprize
