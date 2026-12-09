namespace Autoprize

def PBtreeLatchCrab1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PBtreeLatchCrab1CanCommit snap latest = false

end Autoprize
