namespace Autoprize

def PQuicDplpmtudProbe1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 1500 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PQuicDplpmtudProbe1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 1500

end Autoprize
