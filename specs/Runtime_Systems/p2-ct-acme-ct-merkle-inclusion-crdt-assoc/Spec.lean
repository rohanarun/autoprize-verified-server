namespace Autoprize

def PCtMerkleInclusion7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCtMerkleInclusion7Join (PCtMerkleInclusion7Join a b) c = PCtMerkleInclusion7Join a (PCtMerkleInclusion7Join b c) ∧
    PCtMerkleInclusion7Join a a = a

end Autoprize
