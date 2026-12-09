namespace Autoprize

def PQuicCubicCwnd1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 131072 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PQuicCubicCwnd1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 131072

end Autoprize
