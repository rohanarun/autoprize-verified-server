namespace Autoprize

def PO1SupplySigstoreRekor7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplySigstoreRekor7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
