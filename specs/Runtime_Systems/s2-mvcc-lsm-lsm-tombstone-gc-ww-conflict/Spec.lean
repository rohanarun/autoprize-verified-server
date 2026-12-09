namespace Autoprize

def PLsmTombstoneGc1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PLsmTombstoneGc1CanCommit snap latest = false

end Autoprize
