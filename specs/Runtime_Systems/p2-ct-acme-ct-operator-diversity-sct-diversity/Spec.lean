namespace Autoprize

def PCtOperatorDiversity4QuorumMet (ops : Nat) : Bool := decide (2 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PCtOperatorDiversity4QuorumMet ops = true → ops + 1 > 2

end Autoprize
