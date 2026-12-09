namespace Autoprize

def PLsmSeqnoNewest1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PLsmSeqnoNewest1CanCommit snap latest = false

end Autoprize
