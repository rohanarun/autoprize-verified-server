namespace Autoprize

def PO1SupplyTpmPcrAttest7DecryptOk (auditLogged authzOk : Bool) : Bool := auditLogged && authzOk

def Statement : Prop :=
  ∀ a b : Bool, PO1SupplyTpmPcrAttest7DecryptOk a b = true → a = true ∧ b = true

end Autoprize
