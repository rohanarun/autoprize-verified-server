namespace Autoprize

def PEcdsaP256Rfc69792AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PEcdsaP256Rfc69792AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
