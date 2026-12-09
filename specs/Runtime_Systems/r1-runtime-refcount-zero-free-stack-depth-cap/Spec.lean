namespace Autoprize

def PRefcountZeroFree7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 1024 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PRefcountZeroFree7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 1024

end Autoprize
