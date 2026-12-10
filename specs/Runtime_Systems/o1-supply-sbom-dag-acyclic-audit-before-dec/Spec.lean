namespace Autoprize

def PO1SupplySbomDagAcyclic7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplySbomDagAcyclic7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
