namespace Autoprize

def PRaftSnapInstall4QuorumMet (ops : Nat) : Bool := decide (3 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PRaftSnapInstall4QuorumMet ops = true → ops + 1 > 3

end Autoprize
