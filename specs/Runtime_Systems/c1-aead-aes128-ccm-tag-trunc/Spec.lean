namespace Autoprize

def PAes128Ccm4PlainLen (wireLen : Nat) : Option Nat :=
  if wireLen ≥ 16 then some (wireLen - 16) else none

def Statement : Prop :=
  ∀ w p : Nat, PAes128Ccm4PlainLen w = some p → p + 16 = w ∧ 16 ≤ w

end Autoprize
