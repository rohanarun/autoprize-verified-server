namespace Autoprize

def PPaxosP2bValue4QuorumMet (ops : Nat) : Bool := decide (3 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PPaxosP2bValue4QuorumMet ops = true → ops + 1 > 3

end Autoprize
