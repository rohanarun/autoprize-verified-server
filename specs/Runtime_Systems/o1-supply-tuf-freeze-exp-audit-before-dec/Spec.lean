namespace Autoprize

def PO1SupplyTufFreezeExp7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplyTufFreezeExp7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
