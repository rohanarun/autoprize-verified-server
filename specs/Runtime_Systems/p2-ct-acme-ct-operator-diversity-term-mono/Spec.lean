namespace Autoprize

def PCtOperatorDiversity1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PCtOperatorDiversity1UpdateTerm (PCtOperatorDiversity1UpdateTerm c r1) r2 ∧
    r1 ≤ PCtOperatorDiversity1UpdateTerm (PCtOperatorDiversity1UpdateTerm c r1) r2

end Autoprize
