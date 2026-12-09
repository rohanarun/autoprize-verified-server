namespace Autoprize

def PCtOperatorDiversity2Advance (cur cand : Nat) : Nat := max cur cand

def PCtOperatorDiversity2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCtOperatorDiversity2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCtOperatorDiversity2Run cur cands

end Autoprize
