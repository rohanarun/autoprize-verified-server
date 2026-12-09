namespace Autoprize

def PProxyConnPoolCap0Step (st : Nat) : Nat := if st < 16 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyConnPoolCap0Step st ∧ (st ≤ 16 → PProxyConnPoolCap0Step st ≤ 16)

end Autoprize
