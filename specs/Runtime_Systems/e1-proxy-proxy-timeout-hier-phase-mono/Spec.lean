namespace Autoprize

def PProxyTimeoutHier0Step (st : Nat) : Nat := if st < 12 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyTimeoutHier0Step st ∧ (st ≤ 12 → PProxyTimeoutHier0Step st ≤ 12)

end Autoprize
