namespace Autoprize

def PH3QpackKrcMono0Step (st : Nat) : Nat := if st < 16 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PH3QpackKrcMono0Step st ∧ (st ≤ 16 → PH3QpackKrcMono0Step st ≤ 16)

end Autoprize
