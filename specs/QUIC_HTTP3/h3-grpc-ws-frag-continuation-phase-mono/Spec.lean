namespace Autoprize

def PWsFragContinuation0Step (st : Nat) : Nat := if st < 7 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PWsFragContinuation0Step st ∧ (st ≤ 7 → PWsFragContinuation0Step st ≤ 7)

end Autoprize
