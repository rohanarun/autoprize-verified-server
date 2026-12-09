namespace Autoprize

def PDaneTlsa3118Slice (bufLen offset frameLen : Nat) : Option Nat :=
  if offset + 2 + frameLen ≤ bufLen then some (offset + 2 + frameLen) else none

def Statement : Prop :=
  ∀ buf off flen nxt : Nat,
    PDaneTlsa3118Slice buf off flen = some nxt → off + 2 ≤ nxt ∧ nxt ≤ buf

end Autoprize
