namespace Autoprize

def POcspStapleFresh4QuorumMet (ops : Nat) : Bool := decide (1 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, POcspStapleFresh4QuorumMet ops = true → ops + 1 > 1

end Autoprize
