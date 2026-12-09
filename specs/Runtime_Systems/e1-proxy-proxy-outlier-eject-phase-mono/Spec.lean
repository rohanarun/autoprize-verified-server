namespace Autoprize

def PProxyOutlierEject0Step (st : Nat) : Nat := if st < 10 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyOutlierEject0Step st ∧ (st ≤ 10 → PProxyOutlierEject0Step st ≤ 10)

end Autoprize
