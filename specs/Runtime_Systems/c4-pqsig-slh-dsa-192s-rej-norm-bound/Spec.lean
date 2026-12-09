namespace Autoprize

def PSlhDsa192s2AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PSlhDsa192s2AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
