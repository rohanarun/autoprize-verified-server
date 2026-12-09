namespace Autoprize

def PRaftLeaderComp4QuorumMet (ops : Nat) : Bool := decide (3 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PRaftLeaderComp4QuorumMet ops = true → ops + 1 > 3

end Autoprize
