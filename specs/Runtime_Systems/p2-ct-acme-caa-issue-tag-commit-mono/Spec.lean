namespace Autoprize

def PCaaIssueTag2Advance (cur cand : Nat) : Nat := max cur cand

def PCaaIssueTag2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCaaIssueTag2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCaaIssueTag2Run cur cands

end Autoprize
