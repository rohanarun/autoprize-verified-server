namespace Autoprize

def PH2PriorityRfc92181UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 8 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PH2PriorityRfc92181UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 8

end Autoprize
