namespace Autoprize

def PCtTableSelect2AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PCtTableSelect2AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
