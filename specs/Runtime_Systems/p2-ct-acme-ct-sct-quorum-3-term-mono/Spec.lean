namespace Autoprize

def PCtSctQuorum31UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PCtSctQuorum31UpdateTerm (PCtSctQuorum31UpdateTerm c r1) r2 ∧
    r1 ≤ PCtSctQuorum31UpdateTerm (PCtSctQuorum31UpdateTerm c r1) r2

end Autoprize
