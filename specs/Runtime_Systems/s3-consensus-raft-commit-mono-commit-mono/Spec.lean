namespace Autoprize

def PRaftCommitMono2Advance (cur cand : Nat) : Nat := max cur cand

def PRaftCommitMono2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PRaftCommitMono2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PRaftCommitMono2Run cur cands

end Autoprize
