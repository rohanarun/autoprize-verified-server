namespace Autoprize

def PProxyGrpcTrailers0Step (st : Nat) : Nat := if st < 8 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyGrpcTrailers0Step st ∧ (st ≤ 8 → PProxyGrpcTrailers0Step st ≤ 8)

end Autoprize
