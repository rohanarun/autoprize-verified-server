namespace Autoprize

def PMvccGcHorizon1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PMvccGcHorizon1CanCommit snap latest = false

end Autoprize
