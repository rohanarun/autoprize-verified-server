namespace Autoprize

def PAes128Ccm84PlainLen (wireLen : Nat) : Option Nat :=
  if wireLen ≥ 8 then some (wireLen - 8) else none

def Statement : Prop :=
  ∀ w p : Nat, PAes128Ccm84PlainLen w = some p → p + 8 = w ∧ 8 ≤ w

end Autoprize
