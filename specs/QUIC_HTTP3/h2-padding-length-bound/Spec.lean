namespace Autoprize

def unpaddedLen (padded : Bool) (payloadLen padLen : Nat) : Option Nat :=
  if !padded then some payloadLen
  else if padLen + 1 <= payloadLen then some (payloadLen - 1 - padLen)
  else none

def Statement : Prop :=
  (∀ (payloadLen padLen d : Nat),
    unpaddedLen true payloadLen padLen = some d →
    d + padLen + 1 = payloadLen ∧ d < payloadLen) ∧
  (∀ (payloadLen padLen : Nat),
    payloadLen <= padLen → unpaddedLen true payloadLen padLen = none)

end Autoprize
