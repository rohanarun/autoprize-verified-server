namespace Autoprize

def PQ1MsgAckQuorumIsr9AddMsg (cur sz : Nat) : Nat := if cur + sz ≤ 5 then cur + sz else cur

def Statement : Prop :=
  ∀ cur sz : Nat, cur ≤ 5 → PQ1MsgAckQuorumIsr9AddMsg cur sz ≤ 5

end Autoprize
