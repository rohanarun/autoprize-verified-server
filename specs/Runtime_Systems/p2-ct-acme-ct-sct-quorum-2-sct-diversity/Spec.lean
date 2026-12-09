namespace Autoprize

def PCtSctQuorum24QuorumMet (ops : Nat) : Bool := decide (2 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PCtSctQuorum24QuorumMet ops = true → ops + 1 > 2

end Autoprize
