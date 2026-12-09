namespace Autoprize

def PBtreeMergeBal1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PBtreeMergeBal1CanCommit snap latest = false

end Autoprize
