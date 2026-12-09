namespace Autoprize

def PWsRfc6455Mask0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PWsRfc6455Mask0Step st ∧ (st ≤ 6 → PWsRfc6455Mask0Step st ≤ 6)

end Autoprize
