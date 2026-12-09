namespace Autoprize

def PMvccReadYourOwn1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PMvccReadYourOwn1CanCommit snap latest = false

end Autoprize
