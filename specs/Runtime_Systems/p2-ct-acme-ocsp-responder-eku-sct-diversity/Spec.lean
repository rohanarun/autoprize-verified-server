namespace Autoprize

def POcspResponderEku4QuorumMet (ops : Nat) : Bool := decide (2 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, POcspResponderEku4QuorumMet ops = true → ops + 1 > 2

end Autoprize
