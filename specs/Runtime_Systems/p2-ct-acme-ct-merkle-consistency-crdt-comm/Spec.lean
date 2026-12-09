namespace Autoprize

def PCtMerkleConsistency6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCtMerkleConsistency6Join a b = PCtMerkleConsistency6Join b a

end Autoprize
