namespace Autoprize

def PQ1MsgCronDedupSlot7Owner (part n : Nat) : Nat := part % n

def Statement : Prop :=
  ∀ part n : Nat, 0 < n → PQ1MsgCronDedupSlot7Owner part n < n

end Autoprize
