namespace Autoprize

def PCrlDeltaMerge2Advance (cur cand : Nat) : Nat := max cur cand

def PCrlDeltaMerge2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCrlDeltaMerge2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCrlDeltaMerge2Run cur cands

end Autoprize
