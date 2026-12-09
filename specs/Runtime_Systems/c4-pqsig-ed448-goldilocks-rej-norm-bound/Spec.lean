namespace Autoprize

def PEd448Goldilocks2AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PEd448Goldilocks2AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
