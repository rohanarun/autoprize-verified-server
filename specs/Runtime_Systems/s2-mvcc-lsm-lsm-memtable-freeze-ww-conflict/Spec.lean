namespace Autoprize

def PLsmMemtableFreeze1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PLsmMemtableFreeze1CanCommit snap latest = false

end Autoprize
