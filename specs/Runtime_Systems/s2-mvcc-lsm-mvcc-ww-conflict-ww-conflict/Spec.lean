namespace Autoprize

def PMvccWwConflict1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PMvccWwConflict1CanCommit snap latest = false

end Autoprize
