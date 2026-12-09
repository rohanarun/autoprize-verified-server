namespace Autoprize

def PCtMerkleConsistency2Advance (cur cand : Nat) : Nat := max cur cand

def PCtMerkleConsistency2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCtMerkleConsistency2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCtMerkleConsistency2Run cur cands

end Autoprize
