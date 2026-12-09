namespace Autoprize

def PCtMerkleInclusion1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PCtMerkleInclusion1UpdateTerm (PCtMerkleInclusion1UpdateTerm c r1) r2 ∧
    r1 ≤ PCtMerkleInclusion1UpdateTerm (PCtMerkleInclusion1UpdateTerm c r1) r2

end Autoprize
