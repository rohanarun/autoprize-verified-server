namespace Autoprize

def PSagaCompOrder1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PSagaCompOrder1UpdateTerm (PSagaCompOrder1UpdateTerm c r1) r2 ∧
    r1 ≤ PSagaCompOrder1UpdateTerm (PSagaCompOrder1UpdateTerm c r1) r2

end Autoprize
