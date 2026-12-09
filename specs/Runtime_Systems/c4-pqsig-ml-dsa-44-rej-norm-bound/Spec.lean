namespace Autoprize

def PMlDsa442AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PMlDsa442AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
