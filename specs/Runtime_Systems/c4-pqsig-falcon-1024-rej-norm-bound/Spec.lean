namespace Autoprize

def PFalcon10242AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PFalcon10242AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
