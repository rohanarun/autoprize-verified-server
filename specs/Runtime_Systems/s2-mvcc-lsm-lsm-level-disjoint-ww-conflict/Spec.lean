namespace Autoprize

def PLsmLevelDisjoint1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PLsmLevelDisjoint1CanCommit snap latest = false

end Autoprize
