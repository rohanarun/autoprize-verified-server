namespace Autoprize

def PH3GoawayIdDec0Step (st : Nat) : Nat := if st < 12 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PH3GoawayIdDec0Step st ∧ (st ≤ 12 → PH3GoawayIdDec0Step st ≤ 12)

end Autoprize
