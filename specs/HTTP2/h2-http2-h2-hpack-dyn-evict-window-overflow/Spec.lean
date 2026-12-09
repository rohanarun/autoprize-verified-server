namespace Autoprize

def PH2HpackDynEvict1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 4096 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PH2HpackDynEvict1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 4096

end Autoprize
