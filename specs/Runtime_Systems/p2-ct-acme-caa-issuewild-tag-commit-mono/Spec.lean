namespace Autoprize

def PCaaIssuewildTag2Advance (cur cand : Nat) : Nat := max cur cand

def PCaaIssuewildTag2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCaaIssuewildTag2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCaaIssuewildTag2Run cur cands

end Autoprize
