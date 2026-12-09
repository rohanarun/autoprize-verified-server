namespace Autoprize

def PAcmeOrderFsm1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PAcmeOrderFsm1UpdateTerm (PAcmeOrderFsm1UpdateTerm c r1) r2 ∧
    r1 ≤ PAcmeOrderFsm1UpdateTerm (PAcmeOrderFsm1UpdateTerm c r1) r2

end Autoprize
