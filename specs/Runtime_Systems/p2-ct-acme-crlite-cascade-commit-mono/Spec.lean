namespace Autoprize

def PCrliteCascade2Advance (cur cand : Nat) : Nat := max cur cand

def PCrliteCascade2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCrliteCascade2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCrliteCascade2Run cur cands

end Autoprize
