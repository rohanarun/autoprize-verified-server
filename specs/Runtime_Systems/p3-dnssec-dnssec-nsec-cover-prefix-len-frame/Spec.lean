namespace Autoprize

def PDnssecNsecCover8Slice (bufLen offset frameLen : Nat) : Option Nat :=
  if offset + 2 + frameLen ≤ bufLen then some (offset + 2 + frameLen) else none

def Statement : Prop :=
  ∀ buf off flen nxt : Nat,
    PDnssecNsecCover8Slice buf off flen = some nxt → off + 2 ≤ nxt ∧ nxt ≤ buf

end Autoprize
