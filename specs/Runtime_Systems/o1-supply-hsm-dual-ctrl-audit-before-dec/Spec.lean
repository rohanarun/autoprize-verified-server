namespace Autoprize

def PO1SupplyHsmDualCtrl7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplyHsmDualCtrl7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
