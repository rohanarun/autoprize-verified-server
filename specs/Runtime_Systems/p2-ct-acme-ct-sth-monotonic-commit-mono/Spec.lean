namespace Autoprize

def PCtSthMonotonic2Advance (cur cand : Nat) : Nat := max cur cand

def PCtSthMonotonic2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCtSthMonotonic2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCtSthMonotonic2Run cur cands

end Autoprize
