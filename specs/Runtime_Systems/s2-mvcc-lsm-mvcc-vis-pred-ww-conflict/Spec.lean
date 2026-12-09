namespace Autoprize

def PMvccVisPred1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PMvccVisPred1CanCommit snap latest = false

end Autoprize
