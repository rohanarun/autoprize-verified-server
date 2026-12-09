namespace Autoprize

def PLsmManifestVer1CanCommit (snap latestCommit : Nat) : Bool :=
  decide (latestCommit ≤ snap)

def Statement : Prop :=
  ∀ snap latest : Nat, snap < latest → PLsmManifestVer1CanCommit snap latest = false

end Autoprize
