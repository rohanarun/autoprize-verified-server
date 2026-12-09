namespace Autoprize

def PQuicMaxStreamData1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 32768 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PQuicMaxStreamData1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 32768

end Autoprize
