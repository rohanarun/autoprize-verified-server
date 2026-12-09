namespace Autoprize

def PH2UppercaseHdrRej1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 64 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PH2UppercaseHdrRej1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 64

end Autoprize
