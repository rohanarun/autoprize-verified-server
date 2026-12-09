namespace Autoprize

def PAcmeHttp01Token4QuorumMet (ops : Nat) : Bool := decide (2 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PAcmeHttp01Token4QuorumMet ops = true → ops + 1 > 2

end Autoprize
