namespace Autoprize

def PRaftJointQuorum1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PRaftJointQuorum1UpdateTerm (PRaftJointQuorum1UpdateTerm c r1) r2 ∧
    r1 ≤ PRaftJointQuorum1UpdateTerm (PRaftJointQuorum1UpdateTerm c r1) r2

end Autoprize
