namespace Autoprize

def PRaftLeaderComp2Advance (cur cand : Nat) : Nat := max cur cand

def PRaftLeaderComp2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PRaftLeaderComp2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PRaftLeaderComp2Run cur cands

end Autoprize
