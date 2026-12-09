namespace Autoprize

def PXchacha20Poly13054PlainLen (wireLen : Nat) : Option Nat :=
  if wireLen ≥ 16 then some (wireLen - 16) else none

def Statement : Prop :=
  ∀ w p : Nat, PXchacha20Poly13054PlainLen w = some p → p + 16 = w ∧ 16 ≤ w

end Autoprize
