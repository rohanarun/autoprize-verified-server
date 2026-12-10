namespace Autoprize

def PO1SupplySecretLeaseTtl7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplySecretLeaseTtl7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
