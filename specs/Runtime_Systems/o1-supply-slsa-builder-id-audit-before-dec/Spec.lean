namespace Autoprize

def PO1SupplySlsaBuilderId7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplySlsaBuilderId7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
