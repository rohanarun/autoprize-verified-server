namespace Autoprize

def PChaseLevDeque7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 2048 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PChaseLevDeque7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 2048

end Autoprize
