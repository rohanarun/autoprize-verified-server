namespace Autoprize

def PCtSctQuorum32Advance (cur cand : Nat) : Nat := max cur cand

def PCtSctQuorum32Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCtSctQuorum32Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCtSctQuorum32Run cur cands

end Autoprize
