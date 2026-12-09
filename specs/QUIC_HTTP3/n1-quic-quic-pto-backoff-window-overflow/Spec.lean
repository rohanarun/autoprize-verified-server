namespace Autoprize

def PQuicPtoBackoff1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 60000 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PQuicPtoBackoff1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 60000

end Autoprize
