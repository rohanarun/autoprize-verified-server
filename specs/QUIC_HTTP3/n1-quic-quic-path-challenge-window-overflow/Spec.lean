namespace Autoprize

def PQuicPathChallenge1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 16 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PQuicPathChallenge1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 16

end Autoprize
