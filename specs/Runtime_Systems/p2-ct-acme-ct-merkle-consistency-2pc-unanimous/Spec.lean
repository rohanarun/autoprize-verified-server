namespace Autoprize

def PCtMerkleConsistency5Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → PCtMerkleConsistency5Commit y t = false

end Autoprize
