namespace Autoprize

def PO1SupplyKmsAuditGate7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplyKmsAuditGate7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
