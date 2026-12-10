namespace Autoprize

def PQ1MsgOutboxAtomic7Owner (part n : Nat) : Nat := part % n

def Statement : Prop :=
  ∀ part n : Nat, 0 < n → PQ1MsgOutboxAtomic7Owner part n < n

end Autoprize
