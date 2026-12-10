namespace Autoprize

def PQ1MsgKafkaOffsetMono9AddMsg (cur sz : Nat) : Nat := if cur + sz ≤ 1024 then cur + sz else cur

def Statement : Prop :=
  ∀ cur sz : Nat, cur ≤ 1024 → PQ1MsgKafkaOffsetMono9AddMsg cur sz ≤ 1024

end Autoprize
