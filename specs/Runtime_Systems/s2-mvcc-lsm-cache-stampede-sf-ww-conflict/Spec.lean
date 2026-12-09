namespace Autoprize

def PCacheStampedeSf1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PCacheStampedeSf1CanCommit snap latest = false

end Autoprize
