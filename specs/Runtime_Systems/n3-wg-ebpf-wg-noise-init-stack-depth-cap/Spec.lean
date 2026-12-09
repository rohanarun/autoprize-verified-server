namespace Autoprize

def PWgNoiseInit7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 148 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PWgNoiseInit7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 148

end Autoprize
