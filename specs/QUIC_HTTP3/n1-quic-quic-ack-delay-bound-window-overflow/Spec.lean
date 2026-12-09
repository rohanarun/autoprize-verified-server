namespace Autoprize

def PQuicAckDelayBound1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 1000 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PQuicAckDelayBound1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 1000

end Autoprize
