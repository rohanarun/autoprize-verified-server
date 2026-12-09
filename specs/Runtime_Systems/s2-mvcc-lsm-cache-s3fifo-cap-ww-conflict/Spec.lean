namespace Autoprize

def PCacheS3fifoCap1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PCacheS3fifoCap1CanCommit snap latest = false

end Autoprize
