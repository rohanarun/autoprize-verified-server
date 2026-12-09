namespace Autoprize

def PProxyHedgeCap0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyHedgeCap0Step st ∧ (st ≤ 6 → PProxyHedgeCap0Step st ≤ 6)

end Autoprize
