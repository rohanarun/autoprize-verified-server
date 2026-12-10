namespace Autoprize

def PQ1MsgKafkaCgDisjoint7Owner (part n : Nat) : Nat := part % n

def Statement : Prop :=
  ∀ part n : Nat, 0 < n → PQ1MsgKafkaCgDisjoint7Owner part n < n

end Autoprize
