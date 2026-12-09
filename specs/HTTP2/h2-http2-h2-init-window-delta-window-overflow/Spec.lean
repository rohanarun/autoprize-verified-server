namespace Autoprize

def PH2InitWindowDelta1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 65535 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PH2InitWindowDelta1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 65535

end Autoprize
