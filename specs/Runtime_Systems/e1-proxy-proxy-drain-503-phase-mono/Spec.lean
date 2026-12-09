namespace Autoprize

def PProxyDrain5030Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyDrain5030Step st ∧ (st ≤ 6 → PProxyDrain5030Step st ≤ 6)

end Autoprize
