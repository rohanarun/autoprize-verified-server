namespace Autoprize

def POcb3Aes2564PlainLen (wireLen : Nat) : Option Nat :=
  if wireLen ≥ 16 then some (wireLen - 16) else none

def Statement : Prop :=
  ∀ w p : Nat, POcb3Aes2564PlainLen w = some p → p + 16 = w ∧ 16 ≤ w

end Autoprize
