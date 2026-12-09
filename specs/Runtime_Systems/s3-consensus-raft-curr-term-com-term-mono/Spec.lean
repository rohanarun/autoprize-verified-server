namespace Autoprize

def PRaftCurrTermCom1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PRaftCurrTermCom1UpdateTerm (PRaftCurrTermCom1UpdateTerm c r1) r2 ∧
    r1 ≤ PRaftCurrTermCom1UpdateTerm (PRaftCurrTermCom1UpdateTerm c r1) r2

end Autoprize
