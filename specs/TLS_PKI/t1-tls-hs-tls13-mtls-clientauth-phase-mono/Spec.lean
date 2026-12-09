namespace Autoprize

def PTls13MtlsClientauth0Step (st : Nat) : Nat := if st < 9 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PTls13MtlsClientauth0Step st ∧ (st ≤ 9 → PTls13MtlsClientauth0Step st ≤ 9)

end Autoprize
