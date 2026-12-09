namespace Autoprize

def PRaftLeaseRead1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PRaftLeaseRead1UpdateTerm (PRaftLeaseRead1UpdateTerm c r1) r2 ∧
    r1 ≤ PRaftLeaseRead1UpdateTerm (PRaftLeaseRead1UpdateTerm c r1) r2

end Autoprize
