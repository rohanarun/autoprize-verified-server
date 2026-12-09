namespace Autoprize

def PLbLocalityZone1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 100 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PLbLocalityZone1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 100

end Autoprize
