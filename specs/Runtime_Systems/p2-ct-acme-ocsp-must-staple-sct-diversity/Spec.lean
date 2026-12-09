namespace Autoprize

def POcspMustStaple4QuorumMet (ops : Nat) : Bool := decide (2 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, POcspMustStaple4QuorumMet ops = true → ops + 1 > 2

end Autoprize
