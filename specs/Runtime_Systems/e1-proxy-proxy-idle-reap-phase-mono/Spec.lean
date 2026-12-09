namespace Autoprize

def PProxyIdleReap0Step (st : Nat) : Nat := if st < 12 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyIdleReap0Step st ∧ (st ≤ 12 → PProxyIdleReap0Step st ≤ 12)

end Autoprize
