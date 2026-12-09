namespace Autoprize

def PCtMerkleConsistency1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PCtMerkleConsistency1UpdateTerm (PCtMerkleConsistency1UpdateTerm c r1) r2 ∧
    r1 ≤ PCtMerkleConsistency1UpdateTerm (PCtMerkleConsistency1UpdateTerm c r1) r2

end Autoprize
