namespace Autoprize

def PQ1MsgBatchSizeCap9AddMsg (cur sz : Nat) : Nat := if cur + sz ≤ 1048576 then cur + sz else cur

def Statement : Prop :=
  ∀ cur sz : Nat, cur ≤ 1048576 → PQ1MsgBatchSizeCap9AddMsg cur sz ≤ 1048576

end Autoprize
