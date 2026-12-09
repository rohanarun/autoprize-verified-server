namespace Autoprize

def PFalcon5122AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PFalcon5122AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
