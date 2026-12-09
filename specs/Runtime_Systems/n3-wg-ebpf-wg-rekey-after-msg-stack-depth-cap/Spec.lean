namespace Autoprize

def PWgRekeyAfterMsg7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 65536 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PWgRekeyAfterMsg7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 65536

end Autoprize
