namespace Autoprize

def PPrioAgingPos7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 64 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PPrioAgingPos7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 64

end Autoprize
