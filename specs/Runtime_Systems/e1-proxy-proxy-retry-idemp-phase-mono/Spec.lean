namespace Autoprize

def PProxyRetryIdemp0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyRetryIdemp0Step st ∧ (st ≤ 6 → PProxyRetryIdemp0Step st ≤ 6)

end Autoprize
