namespace Autoprize

def PRlGlobalSync1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 10000 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PRlGlobalSync1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 10000

end Autoprize
