namespace Autoprize

def PH2HpackHuffmanEos1UpdateWin (cur inc : Nat) : Option Nat :=
  if 0 < inc ∧ cur + inc ≤ 256 then some (cur + inc) else none

def Statement : Prop :=
  ∀ cur inc nxt : Nat, PH2HpackHuffmanEos1UpdateWin cur inc = some nxt →
    cur < nxt ∧ nxt ≤ 256

end Autoprize
