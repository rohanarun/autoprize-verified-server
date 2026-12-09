namespace Autoprize

def PH2WindowOverflow1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 2147483647 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PH2WindowOverflow1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 2147483647

end Autoprize
