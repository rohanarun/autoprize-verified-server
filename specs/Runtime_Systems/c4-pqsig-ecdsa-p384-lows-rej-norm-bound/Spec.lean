namespace Autoprize

def PEcdsaP384Lows2AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PEcdsaP384Lows2AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
