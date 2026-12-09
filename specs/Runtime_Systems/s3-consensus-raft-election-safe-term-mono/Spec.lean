namespace Autoprize

def PRaftElectionSafe1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PRaftElectionSafe1UpdateTerm (PRaftElectionSafe1UpdateTerm c r1) r2 ∧
    r1 ≤ PRaftElectionSafe1UpdateTerm (PRaftElectionSafe1UpdateTerm c r1) r2

end Autoprize
