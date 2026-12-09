namespace Autoprize

def PRaftJointQuorum4QuorumMet (ops : Nat) : Bool := decide (4 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PRaftJointQuorum4QuorumMet ops = true → ops + 1 > 4

end Autoprize
