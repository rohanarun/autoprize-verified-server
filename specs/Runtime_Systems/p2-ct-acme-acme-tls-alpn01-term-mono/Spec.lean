namespace Autoprize

def PAcmeTlsAlpn011UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PAcmeTlsAlpn011UpdateTerm (PAcmeTlsAlpn011UpdateTerm c r1) r2 ∧
    r1 ≤ PAcmeTlsAlpn011UpdateTerm (PAcmeTlsAlpn011UpdateTerm c r1) r2

end Autoprize
