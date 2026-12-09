namespace Autoprize

def PTls13AlpnNeg0Step (st : Nat) : Nat := if st < 5 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PTls13AlpnNeg0Step st ∧ (st ≤ 5 → PTls13AlpnNeg0Step st ≤ 5)

end Autoprize
