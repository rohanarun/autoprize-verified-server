namespace Autoprize

def PM1MemsafeZeroOnDrop4Free (isLive : Bool) (liveCnt : Nat) : Bool × Nat :=
  if isLive then (false, liveCnt - 1) else (false, liveCnt)

def Statement : Prop :=
  ∀ n : Nat, (PM1MemsafeZeroOnDrop4Free false n).2 = n ∧ (PM1MemsafeZeroOnDrop4Free true (n + 1)).2 = n

end Autoprize
