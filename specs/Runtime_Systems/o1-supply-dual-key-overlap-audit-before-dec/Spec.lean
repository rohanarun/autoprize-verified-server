namespace Autoprize

def PO1SupplyDualKeyOverlap7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplyDualKeyOverlap7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
