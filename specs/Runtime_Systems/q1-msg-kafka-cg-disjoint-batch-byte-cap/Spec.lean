namespace Autoprize

def PQ1MsgKafkaCgDisjoint9AddMsg (cur sz : Nat) : Nat := if cur + sz ≤ 64 then cur + sz else cur

def Statement : Prop :=
  ∀ cur sz : Nat, cur ≤ 64 → PQ1MsgKafkaCgDisjoint9AddMsg cur sz ≤ 64

end Autoprize
