namespace Autoprize

def PAcmeNonceReplay1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PAcmeNonceReplay1UpdateTerm (PAcmeNonceReplay1UpdateTerm c r1) r2 ∧
    r1 ≤ PAcmeNonceReplay1UpdateTerm (PAcmeNonceReplay1UpdateTerm c r1) r2

end Autoprize
