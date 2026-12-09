namespace Autoprize

def PProxyXffTrust0Step (st : Nat) : Nat := if st < 8 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyXffTrust0Step st ∧ (st ≤ 8 → PProxyXffTrust0Step st ≤ 8)

end Autoprize
