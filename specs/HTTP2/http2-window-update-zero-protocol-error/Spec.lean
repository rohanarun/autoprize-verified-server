namespace Autoprize

def MAX_H2_WIN : Nat := 2147483647

inductive WinResult where
  | ok (newWin : Nat)
  | protocolError
  | flowControlError
  deriving DecidableEq

def applyWindowUpdate (cur inc : Nat) : WinResult :=
  if inc = 0 then .protocolError
  else if cur + inc > MAX_H2_WIN then .flowControlError
  else .ok (cur + inc)

def Statement : Prop :=
  (∀ cur, applyWindowUpdate cur 0 = .protocolError) ∧
  (∀ cur inc, inc > 0 -> cur + inc > MAX_H2_WIN -> applyWindowUpdate cur inc = .flowControlError) ∧
  (∀ cur inc w, applyWindowUpdate cur inc = .ok w -> cur < w ∧ w ≤ MAX_H2_WIN ∧ w = cur + inc)

end Autoprize
