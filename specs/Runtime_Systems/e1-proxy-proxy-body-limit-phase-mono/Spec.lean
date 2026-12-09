namespace Autoprize

def PProxyBodyLimit0Step (st : Nat) : Nat := if st < 16 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyBodyLimit0Step st ∧ (st ≤ 16 → PProxyBodyLimit0Step st ≤ 16)

end Autoprize
