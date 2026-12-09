namespace Autoprize

def PRsaPss20482AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PRsaPss20482AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
