namespace Autoprize

def PM1MemsafeSatSubU644Free (isLive : Bool) (liveCnt : Nat) : Bool × Nat :=
  if isLive then (false, liveCnt - 1) else (false, liveCnt)

def Statement : Prop :=
  ∀ n : Nat, (PM1MemsafeSatSubU644Free false n).2 = n ∧ (PM1MemsafeSatSubU644Free true (n + 1)).2 = n

end Autoprize
