namespace Autoprize

def PEd25519Zip2152AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PEd25519Zip2152AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
