namespace Autoprize

def PProxyShadowIso0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyShadowIso0Step st ∧ (st ≤ 6 → PProxyShadowIso0Step st ≤ 6)

end Autoprize
