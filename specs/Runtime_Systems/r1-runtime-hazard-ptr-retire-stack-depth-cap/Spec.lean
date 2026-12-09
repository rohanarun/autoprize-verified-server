namespace Autoprize

def PHazardPtrRetire7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 128 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PHazardPtrRetire7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 128

end Autoprize
