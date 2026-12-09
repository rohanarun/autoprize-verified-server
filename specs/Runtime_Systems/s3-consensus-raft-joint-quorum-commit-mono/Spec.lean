namespace Autoprize

def PRaftJointQuorum2Advance (cur cand : Nat) : Nat := max cur cand

def PRaftJointQuorum2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PRaftJointQuorum2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PRaftJointQuorum2Run cur cands

end Autoprize
