namespace Autoprize

def PTls13Downgrade110Step (st : Nat) : Nat := if st < 5 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PTls13Downgrade110Step st ∧ (st ≤ 5 → PTls13Downgrade110Step st ≤ 5)

end Autoprize
