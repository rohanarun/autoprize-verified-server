namespace Autoprize

def PRaftLogMatching2Advance (cur cand : Nat) : Nat := max cur cand

def PRaftLogMatching2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PRaftLogMatching2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PRaftLogMatching2Run cur cands

end Autoprize
