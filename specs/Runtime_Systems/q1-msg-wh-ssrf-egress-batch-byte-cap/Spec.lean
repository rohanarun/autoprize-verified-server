namespace Autoprize

def PQ1MsgWhSsrfEgress9AddMsg (cur sz : Nat) : Nat := if cur + sz ≤ 16 then cur + sz else cur

def Statement : Prop :=
  ∀ cur sz : Nat, cur ≤ 16 → PQ1MsgWhSsrfEgress9AddMsg cur sz ≤ 16

end Autoprize
