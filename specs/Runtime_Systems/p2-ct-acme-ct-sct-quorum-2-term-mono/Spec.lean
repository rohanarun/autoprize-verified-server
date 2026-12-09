namespace Autoprize

def PCtSctQuorum21UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PCtSctQuorum21UpdateTerm (PCtSctQuorum21UpdateTerm c r1) r2 ∧
    r1 ≤ PCtSctQuorum21UpdateTerm (PCtSctQuorum21UpdateTerm c r1) r2

end Autoprize
