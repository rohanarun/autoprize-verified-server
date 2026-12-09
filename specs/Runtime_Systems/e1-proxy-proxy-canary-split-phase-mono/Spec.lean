namespace Autoprize

def PProxyCanarySplit0Step (st : Nat) : Nat := if st < 10 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyCanarySplit0Step st ∧ (st ≤ 10 → PProxyCanarySplit0Step st ≤ 10)

end Autoprize
