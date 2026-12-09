namespace Autoprize

def PQuicAntiAmp3x1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 3600 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PQuicAntiAmp3x1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 3600

end Autoprize
