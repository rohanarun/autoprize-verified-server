namespace Autoprize

def PWgCryptokeyRoute7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 256 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PWgCryptokeyRoute7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 256

end Autoprize
