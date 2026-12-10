namespace Autoprize

def PO1SupplySlsaDigestPin7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplySlsaDigestPin7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
