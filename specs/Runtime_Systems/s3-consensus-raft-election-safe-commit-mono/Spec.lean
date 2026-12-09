namespace Autoprize

def PRaftElectionSafe2Advance (cur cand : Nat) : Nat := max cur cand

def PRaftElectionSafe2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PRaftElectionSafe2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PRaftElectionSafe2Run cur cands

end Autoprize
