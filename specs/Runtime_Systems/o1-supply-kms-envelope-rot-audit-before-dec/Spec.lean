namespace Autoprize

def PO1SupplyKmsEnvelopeRot7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplyKmsEnvelopeRot7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
