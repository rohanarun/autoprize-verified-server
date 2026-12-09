namespace Autoprize

def PHotstuffQcChain2Advance (cur cand : Nat) : Nat := max cur cand

def PHotstuffQcChain2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PHotstuffQcChain2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PHotstuffQcChain2Run cur cands

end Autoprize
