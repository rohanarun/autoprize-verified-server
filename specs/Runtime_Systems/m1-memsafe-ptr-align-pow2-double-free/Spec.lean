namespace Autoprize

def PM1MemsafePtrAlignPow24Free (isLive : Bool) (liveCnt : Nat) : Bool × Nat :=
  if isLive then (false, liveCnt - 1) else (false, liveCnt)

def Statement : Prop :=
  ∀ n : Nat, (PM1MemsafePtrAlignPow24Free false n).2 = n ∧ (PM1MemsafePtrAlignPow24Free true (n + 1)).2 = n

end Autoprize
