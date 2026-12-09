namespace Autoprize

def PQuicNewrenoCwnd1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 65536 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PQuicNewrenoCwnd1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 65536

end Autoprize
