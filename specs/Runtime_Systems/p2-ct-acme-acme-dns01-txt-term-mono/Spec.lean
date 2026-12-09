namespace Autoprize

def PAcmeDns01Txt1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PAcmeDns01Txt1UpdateTerm (PAcmeDns01Txt1UpdateTerm c r1) r2 ∧
    r1 ≤ PAcmeDns01Txt1UpdateTerm (PAcmeDns01Txt1UpdateTerm c r1) r2

end Autoprize
