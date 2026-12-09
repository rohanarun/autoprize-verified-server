namespace Autoprize

def PProxyXffTrust1Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PProxyXffTrust1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyXffTrust1Run n (PProxyXffTrust1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyXffTrust1Run n 8 = 8

end Autoprize
