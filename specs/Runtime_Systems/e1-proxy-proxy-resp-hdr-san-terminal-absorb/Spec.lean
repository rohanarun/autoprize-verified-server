namespace Autoprize

def PProxyRespHdrSan1Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PProxyRespHdrSan1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyRespHdrSan1Run n (PProxyRespHdrSan1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyRespHdrSan1Run n 8 = 8

end Autoprize
