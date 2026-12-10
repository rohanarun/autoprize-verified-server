namespace Autoprize

def PO1SupplyKmsEnvelopeRot4CanExport (exportable authOk : Bool) : Bool := exportable && authOk

def Statement : Prop :=
  ∀ a : Bool, PO1SupplyKmsEnvelopeRot4CanExport false a = false

end Autoprize
