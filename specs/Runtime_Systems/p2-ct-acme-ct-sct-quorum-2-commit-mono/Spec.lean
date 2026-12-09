namespace Autoprize

def PCtSctQuorum22Advance (cur cand : Nat) : Nat := max cur cand

def PCtSctQuorum22Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCtSctQuorum22Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCtSctQuorum22Run cur cands

end Autoprize
