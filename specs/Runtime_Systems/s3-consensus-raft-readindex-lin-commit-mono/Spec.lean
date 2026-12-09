namespace Autoprize

def PRaftReadindexLin2Advance (cur cand : Nat) : Nat := max cur cand

def PRaftReadindexLin2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PRaftReadindexLin2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PRaftReadindexLin2Run cur cands

end Autoprize
