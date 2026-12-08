namespace Autoprize

def resourceExhaustedCode : Nat := 8

def checkMsgSize (maxSize msgLen : Nat) : Except Nat Nat :=
  if msgLen <= maxSize then Except.ok msgLen
  else Except.error resourceExhaustedCode

def Statement : Prop :=
  (∀ (m len : Nat), checkMsgSize m len = Except.ok len ↔ len <= m) ∧
  (∀ (m len : Nat), checkMsgSize m len = Except.error 8 ↔ m < len) ∧
  (∀ (m1 m2 len : Nat), m1 <= m2 → checkMsgSize m1 len = Except.ok len → checkMsgSize m2 len = Except.ok len)

end Autoprize
