namespace Autoprize

def PTls13HrrCookie0Step (st : Nat) : Nat := if st < 8 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PTls13HrrCookie0Step st ∧ (st ≤ 8 → PTls13HrrCookie0Step st ≤ 8)

end Autoprize
