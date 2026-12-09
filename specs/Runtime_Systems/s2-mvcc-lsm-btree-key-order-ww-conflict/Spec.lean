namespace Autoprize

def PBtreeKeyOrder1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PBtreeKeyOrder1CanCommit snap latest = false

end Autoprize
