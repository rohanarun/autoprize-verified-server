namespace Autoprize

def PH3WebtransportSess0Step (st : Nat) : Nat := if st < 7 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PH3WebtransportSess0Step st ∧ (st ≤ 7 → PH3WebtransportSess0Step st ≤ 7)

end Autoprize
