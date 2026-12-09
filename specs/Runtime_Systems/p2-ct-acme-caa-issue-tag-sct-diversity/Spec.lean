namespace Autoprize

def PCaaIssueTag4QuorumMet (ops : Nat) : Bool := decide (2 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PCaaIssueTag4QuorumMet ops = true → ops + 1 > 2

end Autoprize
