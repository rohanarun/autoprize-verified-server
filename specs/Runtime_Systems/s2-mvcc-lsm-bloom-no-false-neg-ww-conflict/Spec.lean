namespace Autoprize

def PBloomNoFalseNeg1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PBloomNoFalseNeg1CanCommit snap latest = false

end Autoprize
