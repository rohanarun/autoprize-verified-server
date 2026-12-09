namespace Autoprize

def PProxyRespHdrSan0Step (st : Nat) : Nat := if st < 8 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyRespHdrSan0Step st ∧ (st ≤ 8 → PProxyRespHdrSan0Step st ≤ 8)

end Autoprize
