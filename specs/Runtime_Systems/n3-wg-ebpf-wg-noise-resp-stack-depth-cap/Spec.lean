namespace Autoprize

def PWgNoiseResp7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 92 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PWgNoiseResp7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 92

end Autoprize
