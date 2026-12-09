namespace Autoprize

def PLbMaglevPerm1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 65537 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PLbMaglevPerm1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 65537

end Autoprize
