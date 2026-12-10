namespace Autoprize

def PQ1MsgDelayQueueDue9AddMsg (cur sz : Nat) : Nat := if cur + sz ≤ 3600 then cur + sz else cur

def Statement : Prop :=
  ∀ cur sz : Nat, cur ≤ 3600 → PQ1MsgDelayQueueDue9AddMsg cur sz ≤ 3600

end Autoprize
