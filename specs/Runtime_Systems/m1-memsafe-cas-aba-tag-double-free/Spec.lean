namespace Autoprize

def PM1MemsafeCasAbaTag4Free (isLive : Bool) (liveCnt : Nat) : Bool × Nat :=
  if isLive then (false, liveCnt - 1) else (false, liveCnt)

def Statement : Prop :=
  ∀ n : Nat, (PM1MemsafeCasAbaTag4Free false n).2 = n ∧ (PM1MemsafeCasAbaTag4Free true (n + 1)).2 = n

end Autoprize
