namespace Autoprize

def PRaftLeaderComp1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PRaftLeaderComp1UpdateTerm (PRaftLeaderComp1UpdateTerm c r1) r2 ∧
    r1 ≤ PRaftLeaderComp1UpdateTerm (PRaftLeaderComp1UpdateTerm c r1) r2

end Autoprize
