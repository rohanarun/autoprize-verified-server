namespace Autoprize

def PRaftLogMatching1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PRaftLogMatching1UpdateTerm (PRaftLogMatching1UpdateTerm c r1) r2 ∧
    r1 ≤ PRaftLogMatching1UpdateTerm (PRaftLogMatching1UpdateTerm c r1) r2

end Autoprize
