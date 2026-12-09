namespace Autoprize

def PCtSctQuorum34QuorumMet (ops : Nat) : Bool := decide (3 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PCtSctQuorum34QuorumMet ops = true → ops + 1 > 3

end Autoprize
