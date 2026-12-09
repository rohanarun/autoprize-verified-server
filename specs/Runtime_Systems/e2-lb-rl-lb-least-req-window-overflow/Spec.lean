namespace Autoprize

def PLbLeastReq1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 512 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PLbLeastReq1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 512

end Autoprize
