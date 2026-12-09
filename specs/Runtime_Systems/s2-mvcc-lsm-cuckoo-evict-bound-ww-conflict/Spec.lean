namespace Autoprize

def PCuckooEvictBound1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PCuckooEvictBound1CanCommit snap latest = false

end Autoprize
