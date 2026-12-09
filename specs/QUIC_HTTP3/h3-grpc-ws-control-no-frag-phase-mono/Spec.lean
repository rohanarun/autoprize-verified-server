namespace Autoprize

def PWsControlNoFrag0Step (st : Nat) : Nat := if st < 5 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PWsControlNoFrag0Step st ∧ (st ≤ 5 → PWsControlNoFrag0Step st ≤ 5)

end Autoprize
