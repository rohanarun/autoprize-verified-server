namespace Autoprize

def PMlDsa872AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PMlDsa872AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
