namespace Autoprize

def PRsaPss40962AcceptNorm (zNorm gamma beta : Nat) : Bool :=
  decide (zNorm + beta < gamma)

def Statement : Prop :=
  ∀ z gamma beta : Nat, PRsaPss40962AcceptNorm z gamma beta = true →
    z < gamma ∧ z + beta < gamma

end Autoprize
