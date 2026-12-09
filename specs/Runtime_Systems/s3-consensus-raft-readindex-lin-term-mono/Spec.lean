namespace Autoprize

def PRaftReadindexLin1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PRaftReadindexLin1UpdateTerm (PRaftReadindexLin1UpdateTerm c r1) r2 ∧
    r1 ≤ PRaftReadindexLin1UpdateTerm (PRaftReadindexLin1UpdateTerm c r1) r2

end Autoprize
