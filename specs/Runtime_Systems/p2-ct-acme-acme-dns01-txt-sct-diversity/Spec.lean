namespace Autoprize

def PAcmeDns01Txt4QuorumMet (ops : Nat) : Bool := decide (2 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PAcmeDns01Txt4QuorumMet ops = true → ops + 1 > 2

end Autoprize
