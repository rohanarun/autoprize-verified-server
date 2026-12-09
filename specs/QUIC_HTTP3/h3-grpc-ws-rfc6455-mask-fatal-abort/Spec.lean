namespace Autoprize

def PWsRfc6455Mask4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 6 else if st < 6 then st + 1 else 6

def Statement : Prop :=
  ∀ st : Nat, st ≤ 6 → PWsRfc6455Mask4Handle st true = 6 ∧ st ≤ PWsRfc6455Mask4Handle st false

end Autoprize
