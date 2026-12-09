namespace Autoprize

def PRaftPrevoteTerm1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PRaftPrevoteTerm1UpdateTerm (PRaftPrevoteTerm1UpdateTerm c r1) r2 ∧
    r1 ≤ PRaftPrevoteTerm1UpdateTerm (PRaftPrevoteTerm1UpdateTerm c r1) r2

end Autoprize
