namespace Autoprize

def PPbft3f1Quorum4QuorumMet (ops : Nat) : Bool := decide (5 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PPbft3f1Quorum4QuorumMet ops = true → ops + 1 > 5

end Autoprize
