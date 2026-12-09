namespace Autoprize

def PBtreeLeafLink1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PBtreeLeafLink1CanCommit snap latest = false

end Autoprize
