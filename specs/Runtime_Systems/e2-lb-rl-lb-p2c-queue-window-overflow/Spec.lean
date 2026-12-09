namespace Autoprize

def PLbP2cQueue1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 128 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PLbP2cQueue1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 128

end Autoprize
