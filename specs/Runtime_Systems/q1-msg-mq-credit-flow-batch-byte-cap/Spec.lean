namespace Autoprize

def PQ1MsgMqCreditFlow9AddMsg (cur sz : Nat) : Nat := if cur + sz ≤ 256 then cur + sz else cur

def Statement : Prop :=
  ∀ cur sz : Nat, cur ≤ 256 → PQ1MsgMqCreditFlow9AddMsg cur sz ≤ 256

end Autoprize
