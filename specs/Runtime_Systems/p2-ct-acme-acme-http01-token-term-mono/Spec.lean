namespace Autoprize

def PAcmeHttp01Token1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PAcmeHttp01Token1UpdateTerm (PAcmeHttp01Token1UpdateTerm c r1) r2 ∧
    r1 ≤ PAcmeHttp01Token1UpdateTerm (PAcmeHttp01Token1UpdateTerm c r1) r2

end Autoprize
