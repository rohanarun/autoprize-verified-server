namespace Autoprize

def PProxyRetryBudget0Step (st : Nat) : Nat := if st < 10 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyRetryBudget0Step st ∧ (st ≤ 10 → PProxyRetryBudget0Step st ≤ 10)

end Autoprize
