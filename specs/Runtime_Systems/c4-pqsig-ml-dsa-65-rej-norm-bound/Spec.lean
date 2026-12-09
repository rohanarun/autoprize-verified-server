namespace Autoprize

def PMlDsa652AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PMlDsa652AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
