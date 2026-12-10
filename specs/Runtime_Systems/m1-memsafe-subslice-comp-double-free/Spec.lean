namespace Autoprize

def PM1MemsafeSubsliceComp4Free (isLive : Bool) (liveCnt : Nat) : Bool × Nat :=
  if isLive then (false, liveCnt - 1) else (false, liveCnt)

def Statement : Prop :=
  ∀ n : Nat, (PM1MemsafeSubsliceComp4Free false n).2 = n ∧ (PM1MemsafeSubsliceComp4Free true (n + 1)).2 = n

end Autoprize
