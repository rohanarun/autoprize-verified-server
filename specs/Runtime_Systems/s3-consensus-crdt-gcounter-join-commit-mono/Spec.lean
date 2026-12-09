namespace Autoprize

def PCrdtGcounterJoin2Advance (cur cand : Nat) : Nat := max cur cand

def PCrdtGcounterJoin2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCrdtGcounterJoin2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCrdtGcounterJoin2Run cur cands

end Autoprize
