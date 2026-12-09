namespace Autoprize

def PStructConcCancel7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 256 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PStructConcCancel7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 256

end Autoprize
