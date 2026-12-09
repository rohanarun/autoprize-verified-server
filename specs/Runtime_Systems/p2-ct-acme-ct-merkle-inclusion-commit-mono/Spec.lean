namespace Autoprize

def PCtMerkleInclusion2Advance (cur cand : Nat) : Nat := max cur cand

def PCtMerkleInclusion2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCtMerkleInclusion2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCtMerkleInclusion2Run cur cands

end Autoprize
