namespace Autoprize

def PH2ContinuationAtom1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 16384 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PH2ContinuationAtom1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 16384

end Autoprize
