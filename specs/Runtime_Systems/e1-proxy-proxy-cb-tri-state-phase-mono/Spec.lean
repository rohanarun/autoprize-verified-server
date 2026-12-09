namespace Autoprize

def PProxyCbTriState0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyCbTriState0Step st ∧ (st ≤ 6 → PProxyCbTriState0Step st ≤ 6)

end Autoprize
