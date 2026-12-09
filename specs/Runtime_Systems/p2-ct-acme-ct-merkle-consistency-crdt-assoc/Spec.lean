namespace Autoprize

def PCtMerkleConsistency7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCtMerkleConsistency7Join (PCtMerkleConsistency7Join a b) c = PCtMerkleConsistency7Join a (PCtMerkleConsistency7Join b c) ∧
    PCtMerkleConsistency7Join a a = a

end Autoprize
