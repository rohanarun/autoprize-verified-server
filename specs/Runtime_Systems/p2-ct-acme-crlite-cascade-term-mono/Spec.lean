namespace Autoprize

def PCrliteCascade1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PCrliteCascade1UpdateTerm (PCrliteCascade1UpdateTerm c r1) r2 ∧
    r1 ≤ PCrliteCascade1UpdateTerm (PCrliteCascade1UpdateTerm c r1) r2

end Autoprize
