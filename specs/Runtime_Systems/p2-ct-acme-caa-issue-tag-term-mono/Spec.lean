namespace Autoprize

def PCaaIssueTag1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PCaaIssueTag1UpdateTerm (PCaaIssueTag1UpdateTerm c r1) r2 ∧
    r1 ≤ PCaaIssueTag1UpdateTerm (PCaaIssueTag1UpdateTerm c r1) r2

end Autoprize
