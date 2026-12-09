namespace Autoprize

def PBtreeSplitBal1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PBtreeSplitBal1CanCommit snap latest = false

end Autoprize
