namespace Autoprize

def PProxyRespHdrSan3Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PProxyRespHdrSan3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyRespHdrSan3Run n (PProxyRespHdrSan3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 8 → PProxyRespHdrSan3Run n s = min (s + n) 8

end Autoprize
