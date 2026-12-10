namespace Autoprize

def PQ1MsgVisTimeoutExt9AddMsg (cur sz : Nat) : Nat := if cur + sz ≤ 300 then cur + sz else cur

def Statement : Prop :=
  ∀ cur sz : Nat, cur ≤ 300 → PQ1MsgVisTimeoutExt9AddMsg cur sz ≤ 300

end Autoprize
