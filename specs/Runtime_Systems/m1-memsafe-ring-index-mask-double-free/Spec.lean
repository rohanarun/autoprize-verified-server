namespace Autoprize

def PM1MemsafeRingIndexMask4Free (isLive : Bool) (liveCnt : Nat) : Bool × Nat :=
  if isLive then (false, liveCnt - 1) else (false, liveCnt)

def Statement : Prop :=
  ∀ n : Nat, (PM1MemsafeRingIndexMask4Free false n).2 = n ∧ (PM1MemsafeRingIndexMask4Free true (n + 1)).2 = n

end Autoprize
