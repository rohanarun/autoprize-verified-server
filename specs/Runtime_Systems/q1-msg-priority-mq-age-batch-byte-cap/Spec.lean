namespace Autoprize

def PQ1MsgPriorityMqAge9AddMsg (cur sz : Nat) : Nat := if cur + sz ≤ 16 then cur + sz else cur

def Statement : Prop :=
  ∀ cur sz : Nat, cur ≤ 16 → PQ1MsgPriorityMqAge9AddMsg cur sz ≤ 16

end Autoprize
