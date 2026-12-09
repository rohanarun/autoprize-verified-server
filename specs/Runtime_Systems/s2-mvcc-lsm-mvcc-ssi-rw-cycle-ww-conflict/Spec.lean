namespace Autoprize

def PMvccSsiRwCycle1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PMvccSsiRwCycle1CanCommit snap latest = false

end Autoprize
