namespace Autoprize

def PCtMerkleInclusion6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCtMerkleInclusion6Join a b = PCtMerkleInclusion6Join b a

end Autoprize
