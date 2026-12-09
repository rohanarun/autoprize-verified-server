namespace Autoprize

def PRaftCommitMono1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PRaftCommitMono1UpdateTerm (PRaftCommitMono1UpdateTerm c r1) r2 ∧
    r1 ≤ PRaftCommitMono1UpdateTerm (PRaftCommitMono1UpdateTerm c r1) r2

end Autoprize
