namespace Autoprize

def PQuicMaxStreams1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 128 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PQuicMaxStreams1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 128

end Autoprize
