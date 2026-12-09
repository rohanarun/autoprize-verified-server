namespace Autoprize

def PProxyCbProbeCap0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyCbProbeCap0Step st ∧ (st ≤ 6 → PProxyCbProbeCap0Step st ≤ 6)

end Autoprize
