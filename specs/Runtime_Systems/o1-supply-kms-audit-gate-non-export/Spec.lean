namespace Autoprize

def PO1SupplyKmsAuditGate4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyKmsAuditGate4CanExport false a = false

end Autoprize
