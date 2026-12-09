namespace Autoprize

def PRaftLeaseRead2Advance (cur cand : Nat) : Nat := max cur cand

def PRaftLeaseRead2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PRaftLeaseRead2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PRaftLeaseRead2Run cur cands

end Autoprize
