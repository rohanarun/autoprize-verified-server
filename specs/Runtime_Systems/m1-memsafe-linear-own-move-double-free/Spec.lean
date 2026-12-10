namespace Autoprize

def PM1MemsafeLinearOwnMove4Free (isLive : Bool) (liveCnt : Nat) : Bool × Nat :=
  if isLive then (false, liveCnt - 1) else (false, liveCnt)

def Statement : Prop :=
  ∀ n : Nat, (PM1MemsafeLinearOwnMove4Free false n).2 = n ∧ (PM1MemsafeLinearOwnMove4Free true (n + 1)).2 = n

end Autoprize
