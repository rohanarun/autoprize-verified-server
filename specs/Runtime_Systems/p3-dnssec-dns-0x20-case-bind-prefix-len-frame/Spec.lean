namespace Autoprize

def PDns0x20CaseBind8Slice (bufLen offset frameLen : Nat) : Option Nat :=
  if offset + 2 + frameLen ≤ bufLen then some (offset + 2 + frameLen) else none

def Statement : Prop :=
  ∀ buf off flen nxt : Nat,
    PDns0x20CaseBind8Slice buf off flen = some nxt → off + 2 ≤ nxt ∧ nxt ≤ buf

end Autoprize
