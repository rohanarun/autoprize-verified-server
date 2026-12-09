namespace Autoprize

def PQuicKeyPhaseBit1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 32 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PQuicKeyPhaseBit1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 32

end Autoprize
