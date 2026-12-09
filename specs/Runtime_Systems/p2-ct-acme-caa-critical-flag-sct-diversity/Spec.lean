namespace Autoprize

def PCaaCriticalFlag4QuorumMet (ops : Nat) : Bool := decide (2 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PCaaCriticalFlag4QuorumMet ops = true → ops + 1 > 2

end Autoprize
