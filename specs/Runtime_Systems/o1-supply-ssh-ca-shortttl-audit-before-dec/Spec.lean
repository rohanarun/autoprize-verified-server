namespace Autoprize

def PO1SupplySshCaShortttl7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplySshCaShortttl7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
