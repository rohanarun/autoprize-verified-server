namespace Autoprize

def P2pcAtomicCommit4QuorumMet (ops : Nat) : Bool := decide (5 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, P2pcAtomicCommit4QuorumMet ops = true → ops + 1 > 5

end Autoprize
