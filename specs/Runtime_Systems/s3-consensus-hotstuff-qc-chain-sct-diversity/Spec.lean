namespace Autoprize

def PHotstuffQcChain4QuorumMet (ops : Nat) : Bool := decide (5 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PHotstuffQcChain4QuorumMet ops = true → ops + 1 > 5

end Autoprize
