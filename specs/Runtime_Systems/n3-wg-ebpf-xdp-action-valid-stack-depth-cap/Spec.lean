namespace Autoprize

def PXdpActionValid7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 1500 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PXdpActionValid7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 1500

end Autoprize
