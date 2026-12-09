namespace Autoprize

def PCtMontgomerySwap2AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PCtMontgomerySwap2AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
