namespace Autoprize

def PAcmeTlsAlpn014QuorumMet (ops : Nat) : Bool := decide (2 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PAcmeTlsAlpn014QuorumMet ops = true → ops + 1 > 2

end Autoprize
