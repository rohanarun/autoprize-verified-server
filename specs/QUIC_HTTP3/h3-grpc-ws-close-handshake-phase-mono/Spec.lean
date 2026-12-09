namespace Autoprize

def PWsCloseHandshake0Step (st : Nat) : Nat := if st < 5 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PWsCloseHandshake0Step st ∧ (st ≤ 5 → PWsCloseHandshake0Step st ≤ 5)

end Autoprize
