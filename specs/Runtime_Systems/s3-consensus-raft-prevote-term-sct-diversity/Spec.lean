namespace Autoprize

def PRaftPrevoteTerm4QuorumMet (ops : Nat) : Bool := decide (3 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PRaftPrevoteTerm4QuorumMet ops = true → ops + 1 > 3

end Autoprize
