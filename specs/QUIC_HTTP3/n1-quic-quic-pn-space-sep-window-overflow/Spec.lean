namespace Autoprize

def PQuicPnSpaceSep1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 1024 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PQuicPnSpaceSep1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 1024

end Autoprize
